import 'dart:async';

import 'connectivity_monitor.dart';
import 'sync_state.dart';

/// Observa la conectividad y expone su estado a la UI
class SyncService {
  SyncService({required this.monitor});

  final ConnectivityMonitor monitor;

  final StreamController<SyncState> _controller =
      StreamController<SyncState>.broadcast();
  StreamSubscription<bool>? _networkSubscription;
  SyncState _state = const SyncState();
  bool _disposed = false;

  SyncState get state => _state;

  /// stream del estado global observable.
  Stream<SyncState> get stream async* {
    /// iniciamos con _state para que los nuevos suscriptores obtengan el estado actual sin esperar un cambio
    yield _state;
    yield* _controller.stream;
  }

  void _emit(SyncState next) {
    _state = next;
    if (!_disposed && !_controller.isClosed) _controller.add(next);
  }

  Future<void> start() async {
    final bool online = await monitor.isOnline;
    _emit(
      _state.copyWith(
        connection: online ? ConnectionStatus.online : ConnectionStatus.offline,
      ),
    );

    _networkSubscription = monitor.onChanged.listen((bool online) {
      final ConnectionStatus next = online
          ? ConnectionStatus.online
          : ConnectionStatus.offline;
      if (next == _state.connection) return;
      _emit(_state.copyWith(connection: next));
    });
  }

  Future<void> dispose() async {
    _disposed = true;
    await _networkSubscription?.cancel();
    await _controller.close();
  }
}
