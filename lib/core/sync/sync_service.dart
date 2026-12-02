import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../network/graphql_client.dart';
import '../network/pokeapi_queries.dart';
import 'connectivity_monitor.dart';
import 'sync_state.dart';

/// Coordina la conectividad y la disponibilidad real del servicio
class SyncService {
  SyncService({
    required this.monitor,
    required this.client,
    this.pollInterval = const Duration(seconds: 30),
    this.syncVisibilityDelay = const Duration(milliseconds: 350),
    this.probeRetries = 1,
    this.probeRetryDelay = const Duration(milliseconds: 1500),
    this.healthTimeout = const Duration(seconds: 6),
    this.healthQuery = kHealthQuery,
    this.simulating,
    this.integrityCheck,
    this.integrityInterval = const Duration(seconds: 60),
  });

  final ConnectivityMonitor monitor;
  final GraphQlClient client;

  /// Cada cuánto se re-comprueba el servicio con red disponible
  final Duration pollInterval;

  /// Retardo mínimo antes de mostrar "Sincronizando"
  final Duration syncVisibilityDelay;

  /// Intentos extra por comprobación antes de declarar el servicio caído
  final int probeRetries;

  /// Espera entre reintentos de la comprobación de salud
  final Duration probeRetryDelay;

  final Duration healthTimeout;

  final String healthQuery;

  /// Indica si el interruptor de depuración está simulando una caída
  final bool Function()? simulating;

  /// Comprobación de integridad del catálogo
  final Future<void> Function()? integrityCheck;

  /// Cada cuánto se verifica la integridad con el servicio disponible
  final Duration integrityInterval;

  final StreamController<SyncState> _controller =
      StreamController<SyncState>.broadcast();

  SyncState _state = const SyncState();
  StreamSubscription<bool>? _networkSubscription;
  Timer? _pollTimer;
  Timer? _syncVisibilityTimer;
  Timer? _integrityTimer;

  /// Operaciones de sincronización simultáneas
  int _activeSyncs = 0;

  /// Comprobación en vuelo, para no solaparlas
  Future<void>? _inflightCheck;

  bool _disposed = false;

  SyncState get state => _state;

  /// Stream del estado global observable
  Stream<SyncState> get stream async* {
    /// Se emite `_state` para que un nuevo suscriptor no espere un cambio
    yield _state;
    yield* _controller.stream;
  }

  void _emit(SyncState next) {
    _state = next;
    if (!_disposed && !_controller.isClosed) _controller.add(next);
  }

  /// Arranca el monitoreo. No espera al `ping`: la primera verificación se hace
  /// en segundo plano para no retrasar el primer frame
  Future<void> start() async {
    final bool hasNetwork = await monitor.isOnline;
    _emit(
      _state.copyWith(
        service: hasNetwork ? ServiceStatus.verifying : ServiceStatus.offline,
      ),
    );

    _networkSubscription = monitor.onChanged.listen(
      (bool online) => unawaited(_onNetworkChanged(online)),
    );
    _pollTimer = Timer.periodic(
      pollInterval,
      (Timer _) => unawaited(refreshAvailability()),
    );

    if (hasNetwork) unawaited(refreshAvailability());

    /// Verificación de integridad inicial y periódica. No se re-lanza si no hay servicio: el sondeo ya informa del estado
    if (integrityCheck != null) {
      unawaited(_runIntegrityCheck());
      _integrityTimer = Timer.periodic(
        integrityInterval,
        (Timer _) => unawaited(_runIntegrityCheck()),
      );
    }
  }

  /// Ejecuta la comprobación de integridad solo con el servicio disponible
  Future<void> _runIntegrityCheck() async {
    if (_disposed || integrityCheck == null) return;
    if (!_state.canAttemptRemote) return;
    try {
      await track(integrityCheck!);
    } on Object catch (error) {
      debugPrint('[Pokedex][sync] verificación de integridad omitida: $error');
    }
  }

  /// Vuelve a comprobar la disponibilidad del servicio ahora mismo
  Future<void> refreshAvailability({bool showVerifying = false}) {
    final Future<void>? inflight = _inflightCheck;
    if (inflight != null) return inflight;

    final Future<void> check = _runCheck(showVerifying: showVerifying);
    _inflightCheck = check;
    return check.whenComplete(() => _inflightCheck = null);
  }

  Future<void> _runCheck({required bool showVerifying}) async {
    final bool hasNetwork = await monitor.isOnline;
    if (_disposed) return;

    /// Sin red no hay nada que comprobar: es el estado más barato y fiable
    if (!hasNetwork) {
      _emit(
        _state.copyWith(
          service: ServiceStatus.offline,
          lastCheckedAt: DateTime.now(),
        ),
      );
      return;
    }

    if (showVerifying) {
      _emit(_state.copyWith(service: ServiceStatus.verifying));
    }

    final bool reachable = await _probe();
    if (_disposed) return;

    final ServiceStatus service = reachable
        ? ServiceStatus.online
        : ServiceStatus.unavailable;

    /// Al recuperar el servicio se descarta el error de sincronización previo:
    /// el siguiente intento lo volverá a marcar si falla
    final SyncActivity activity =
        service == ServiceStatus.online &&
                _state.activity == SyncActivity.failed
            ? SyncActivity.idle
            : _state.activity;

    _emit(
      _state.copyWith(
        service: service,
        activity: activity,
        lastCheckedAt: DateTime.now(),
        simulateOutage: simulating?.call() ?? false,
      ),
    );
  }

  Future<void> _onNetworkChanged(bool online) async {
    if (!online) {
      _emit(
        _state.copyWith(
          service: ServiceStatus.offline,
          lastCheckedAt: DateTime.now(),
        ),
      );
      return;
    }
    await refreshAvailability(showVerifying: true);
  }

  /// Comprueba la salud real del endpoint GraphQL, con un reintento corto para
  /// absorber fallos puntuales
  Future<bool> _probe() async {
    for (int attempt = 0; attempt <= probeRetries; attempt++) {
      if (await _ping()) return true;
      if (attempt < probeRetries && !_disposed) {
        await Future<void>.delayed(probeRetryDelay);
      }
    }
    return false;
  }

  Future<bool> _ping() async {
    try {
      await client.query(healthQuery, timeout: healthTimeout);
      return true;
    } on Object catch (error) {
      debugPrint('[Pokedex][sync] ping fallido: $error');
      return false;
    }
  }

  /// Marca el inicio y el fin de una operación de sincronización.
  Future<T> track<T>(Future<T> Function() action) async {
    _beginSync();
    try {
      final T result = await action();
      _endSync(failed: false);
      return result;
    } on Object {
      _endSync(failed: true);
      rethrow;
    }
  }

  void _beginSync() {
    _activeSyncs++;
    if (_activeSyncs > 1) return;

    _syncVisibilityTimer?.cancel();
    _syncVisibilityTimer = Timer(syncVisibilityDelay, () {
      if (_activeSyncs > 0 && !_disposed) {
        _emit(_state.copyWith(activity: SyncActivity.syncing));
      }
    });
  }

  void _endSync({required bool failed}) {
    _activeSyncs = math.max(0, _activeSyncs - 1);
    if (_activeSyncs > 0) return;

    _syncVisibilityTimer?.cancel();

    /// Un éxito limpia el error previo; un fallo lo marca. Si la operación fue
    /// tan corta que nunca se publicó `syncing`, no hay nada más que hacer
    final SyncActivity next = failed ? SyncActivity.failed : SyncActivity.idle;
    if (next != _state.activity) {
      _emit(_state.copyWith(activity: next));
    }
  }

  Future<void> dispose() async {
    _disposed = true;
    _syncVisibilityTimer?.cancel();
    _pollTimer?.cancel();
    _integrityTimer?.cancel();
    await _networkSubscription?.cancel();
    await _controller.close();
  }
}
