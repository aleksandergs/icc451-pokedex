import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../core/errors/failure.dart';
import '../../../core/sync/sync_service.dart';
import '../domain/catalog_filter.dart';
import '../domain/pokemon.dart';
import '../domain/pokemon_repository.dart';

/// Estado del catálogo: mantiene en memoria la **ventana** visible, que siempre
/// se recalcula desde la base local con el filtro y el orden activos.
class CatalogState {
  const CatalogState({
    this.items = const <PokemonSummary>[],
    this.hasMore = true,
    this.loadingMore = false,
    this.refreshing = false,
    this.refreshError = false,
    this.downloading = false,
    this.consumed = 0,
    this.coverage = const CatalogCoverage(local: 0),
    this.error,
  });

  final List<PokemonSummary> items;

  /// Quedan filas que mostrar (locales o por indexar).
  final bool hasMore;

  final bool loadingMore;
  final bool refreshing;

  /// Descarga del catálogo completo en curso (acción explícita del usuario).
  final bool downloading;

  /// Indica si el error actual vino de un refresh (no de cargar más).
  final bool refreshError;

  /// Filas pedidas al repositorio para armar la ventana. La siguiente recarga
  /// consistente pide `consumed + catalogPageSize`.
  final int consumed;

  /// Cuánto del catálogo remoto está descargado
  final CatalogCoverage coverage;

  final AppFailure? error;

  /// `true` cuando la interfaz debe avisar que trabaja con un catálogo parcial.
  bool get isPartial => coverage.isPartial;

  CatalogState copyWith({
    List<PokemonSummary>? items,
    bool? hasMore,
    bool? loadingMore,
    bool? refreshing,
    bool? refreshError,
    bool? downloading,
    int? consumed,
    CatalogCoverage? coverage,
    AppFailure? error,
    bool clearError = false,
  }) => CatalogState(
    items: items ?? this.items,
    hasMore: hasMore ?? this.hasMore,
    loadingMore: loadingMore ?? this.loadingMore,
    refreshing: refreshing ?? this.refreshing,
    refreshError: clearError ? false : (refreshError ?? this.refreshError),
    downloading: downloading ?? this.downloading,
    consumed: consumed ?? this.consumed,
    coverage: coverage ?? this.coverage,
    error: clearError ? null : (error ?? this.error),
  );
}

/// Carga el catálogo por páginas desde la base local.
///
/// La ventana se pide siempre con `offset: 0` y se reemplaza entera, así el
/// orden es el del filtro activo y no el de llegada de las filas (antes se
/// anexaba, y al ordenar Z-A la lista quedaba ordenada por lotes).
class CatalogNotifier extends AsyncNotifier<CatalogState> {
  PokemonRepository get _repository => ref.read(pokemonRepositoryProvider);

  /// Servicio que expone la actividad de sincronización al indicador global
  SyncService get _sync => ref.read(syncServiceProvider);

  /// Filtro con el que se está cargando la ventana.
  CatalogFilter _filter = const CatalogFilter();

  /// Idioma activo: decide qué nombre localizado se usa para ordenar.
  String _languageCode = 'es';

  /// Generación actual de carga; invalida respuestas de operaciones viejas.
  int _generation = 0;

  /// Si el servicio se considera alcanzable (o aún no se sabe). Con la API
  /// caída o sin red no se intentan peticiones remotas
  bool get _allowRemote =>
      ref.read(syncStateProvider).value?.canAttemptRemote ?? true;

  /// Pide una página al repositorio. Siempre lee de la base local; si hay red,
  /// el repositorio aprovecha para indexar un lote más del catálogo.
  Future<CatalogPageResult> _loadPage({
    required int offset,
    required int limit,
    bool? allowRemote,
  }) => _repository.loadCatalogPage(
    _filter,
    offset: offset,
    limit: limit,
    allowRemote: allowRemote ?? _allowRemote,
    languageCode: _languageCode,
  );

  /// Igual que [_loadPage] pero avisando al indicador global de que hay
  /// sincronización en curso
  Future<CatalogPageResult> _trackedPage({
    required int offset,
    required int limit,
    bool? allowRemote,
  }) => _sync.track(
    () => _loadPage(offset: offset, limit: limit, allowRemote: allowRemote),
  );

  CatalogState _stateFromPage(
    CatalogPageResult page, {
    required int consumed,
    AppFailure? error,
    bool refreshing = false,
    bool downloading = false,
    bool refreshError = false,
  }) => CatalogState(
    items: page.items,
    hasMore: page.hasMore,
    consumed: consumed,
    coverage: page.coverage,
    refreshing: refreshing,
    downloading: downloading,
    refreshError: refreshError,
    error: error ?? page.error,
  );

  @override
  Future<CatalogState> build() async {
    /// Filtros e idioma son dependencias: al cambiarlos la ventana se recarga
    /// desde la base local (los filtros viven en SQL, no en el remoto).
    _filter = ref.watch(catalogFilterProvider);
    _languageCode = ref.watch(localeProvider).languageCode;
    _generation++;

    /// Primero se lee SOLO la base local: la pantalla aparece de inmediato con lo
    /// que haya guardado y no espera a la red para pintar.
    CatalogState initial;
    try {
      final CatalogPageResult local = await _repository
          .loadCatalogPage(
            _filter,
            offset: 0,
            limit: catalogPageSize,
            allowRemote: false,
            languageCode: _languageCode,
          )
          .timeout(_loadTimeout);
      initial = _stateFromPage(local, consumed: catalogPageSize);
    } on Object catch (error) {
      /// `build()` nunca debe quedar pendiente: si falla la lectura local se
      /// devuelve un estado con el error para que la pantalla muestre el aviso y
      /// el botón de reintentar en vez de un spinner sin fin.
      final AppFailure failure = _asFailure(error);
      debugPrint('[Pokedex][catalogo] carga local fallida: $failure');
      initial = CatalogState(error: failure);
    }

    /// La sincronización con el servicio empieza después del primer frame, para
    /// no retrasar la pintura ni modificar el provider mientras se construye.
    WidgetsBinding.instance.addPostFrameCallback((Duration _) {
      if (!ref.mounted) return;
      unawaited(refresh());
    });

    return initial;
  }

  /// Tope duro para una lectura de página: por debajo hay timeouts de red, pero
  /// un fallo en la base local o un futuro compartido atascado no deben dejar la
  /// pantalla cargando indefinidamente.
  static const Duration _loadTimeout = Duration(seconds: 45);

  /// Cualquier excepción se traduce a un fallo del dominio
  static AppFailure _asFailure(Object error) => error is AppFailure
      ? error
      : AppFailure(FailureType.unknown, message: '$error');

  /// Actualiza lo que el usuario ve: verifica contra el remoto las filas
  /// visibles (detección de alteraciones y cambios, OF-19) y vuelve a leer la
  /// ventana desde la base local.
  ///
  /// No mueve el cursor del índice ni re-descarga páginas ya almacenadas, que
  /// era el coste del modelo anterior.
  Future<void> refresh() async {
    final int generation = ++_generation;
    final CatalogState current = state.value ?? const CatalogState();
    final int window = current.items.isEmpty
        ? catalogPageSize
        : current.items.length;

    /// Cancelamos cualquier "cargar más" en vuelo para que no quede el spinner.
    state = AsyncData<CatalogState>(
      current.copyWith(refreshing: true, loadingMore: false, clearError: true),
    );

    AppFailure? failure;
    try {
      final CatalogPageResult page = await _sync.track(() async {
        if (_allowRemote && current.items.isNotEmpty) {
          try {
            await _repository.verifyIntegrity(
              pokemonIds: current.items.map((PokemonSummary p) => p.id),
            );
          } on Object catch (error) {
            failure = error is AppFailure
                ? error
                : AppFailure(FailureType.unknown, message: '$error');
          }
        }
        return _loadPage(offset: 0, limit: window);
      });
      if (generation != _generation) return;
      state = AsyncData<CatalogState>(
        _stateFromPage(
          page,
          consumed: window,
          error: failure,
          refreshError: failure != null,
        ),
      );
    } on AppFailure catch (error) {
      if (generation != _generation) return;
      state = AsyncData<CatalogState>(
        current.copyWith(
          refreshing: false,
          loadingMore: false,
          refreshError: true,
          error: error,
        ),
      );
    } on Object catch (error) {
      /// Mismo motivo que en `build()`: el `refreshing` debe apagarse siempre o
      /// la pantalla se queda con el spinner para siempre.
      if (generation != _generation) return;
      debugPrint('[Pokedex][catalogo] refresh fallido: $error');
      state = AsyncData<CatalogState>(
        current.copyWith(
          refreshing: false,
          loadingMore: false,
          refreshError: true,
          error: _asFailure(error),
        ),
      );
    }
  }

  /// Amplía la ventana una página y la recalcula entera desde local.
  Future<void> loadMore() async {
    final CatalogState? current = state.value;
    if (current == null ||
        !current.hasMore ||
        current.loadingMore ||
        current.refreshing ||
        current.downloading) {
      return;
    }

    final int generation = _generation;
    final int window = current.consumed + catalogPageSize;

    state = AsyncData<CatalogState>(
      current.copyWith(loadingMore: true, clearError: true),
    );

    try {
      final CatalogPageResult page = await _trackedPage(
        offset: 0,
        limit: window,
      );
      if (generation != _generation) return;
      state = AsyncData<CatalogState>(_stateFromPage(page, consumed: window));
    } on AppFailure catch (failure) {
      if (generation != _generation) return;
      state = AsyncData<CatalogState>(
        current.copyWith(loadingMore: false, error: failure),
      );
    } on Object catch (error) {
      if (generation != _generation) return;
      state = AsyncData<CatalogState>(
        current.copyWith(
          loadingMore: false,
          error: AppFailure(FailureType.unknown, message: '$error'),
        ),
      );
    }
  }

  /// Permite reintentar la carga de una página que falló. También sirve para
  /// "buscar más" cuando un filtro todavía no encontró resultados: al indexar
  /// un lote más puede aparecer alguna coincidencia.
  Future<void> retryLoadMore() async {
    final CatalogState? current = state.value;
    if (current == null || current.loadingMore || current.refreshing) return;
    state = AsyncData<CatalogState>(
      current.copyWith(hasMore: true, clearError: true),
    );
    await loadMore();
  }

  /// Descarga el catálogo completo (acción explícita del usuario).
  ///
  /// Sincroniza el índice lote a lote y refresca la ventana entre lotes, así el
  /// progreso se ve y la lista nunca queda vacía. El cursor queda persistido
  /// en `sync_state`, por lo que se puede interrumpir y reanudar (PS-07), y no
  /// se permite ejecutarla dos veces a la vez (RNF-RES-03).
  Future<void> downloadCatalog() async {
    final CatalogState? current = state.value;
    if (current == null || current.downloading || current.refreshing) return;

    final int generation = _generation;
    final int window = current.items.isEmpty
        ? catalogPageSize
        : current.items.length;

    state = AsyncData<CatalogState>(
      current.copyWith(downloading: true, loadingMore: false, clearError: true),
    );

    /// El primer lote admite reparación: si una descarga anterior dejó el cursor
    /// agotado con huecos, se reindexa y se sigue bajando sin que el usuario
    /// tenga que vaciar la caché
    bool repair = true;

    try {
      await _sync.track(() async {
        while (true) {
          final int rows = await _repository.syncCatalogIndex(
            batches: 1,
            repair: repair,
          );
          repair = false;
          if (!ref.mounted || generation != _generation) return;

          final CatalogPageResult page = await _loadPage(
            offset: 0,
            limit: window,
            allowRemote: false,
          );
          if (!ref.mounted || generation != _generation) return;

          state = AsyncData<CatalogState>(
            _stateFromPage(page, consumed: window, downloading: rows > 0),
          );
          if (rows == 0) break;
        }
      });
    } on AppFailure catch (failure) {
      if (generation != _generation) return;
      state = AsyncData<CatalogState>(
        (state.value ?? current).copyWith(downloading: false, error: failure),
      );
    } on Object catch (error) {
      if (generation != _generation) return;
      debugPrint('[Pokedex][catalogo] descarga fallida: $error');
      state = AsyncData<CatalogState>(
        (state.value ?? current).copyWith(
          downloading: false,
          error: _asFailure(error),
        ),
      );
    } finally {
      if (ref.mounted) {
        final CatalogState last = state.value ?? current;
        if (last.downloading) {
          state = AsyncData<CatalogState>(last.copyWith(downloading: false));
        }
      }
    }
  }

  /// Borra la caché local y vuelve a cargar desde la red.
  Future<void> clearCache() async {
    _generation++;
    await _repository.clearCatalog();
    state = const AsyncData<CatalogState>(
      CatalogState(items: <PokemonSummary>[], hasMore: true),
    );
    await refresh();
  }

  /// Cuando la red vuelve, reanuda la actualización: verifica los Pokémon visibles, sigue
  /// indexando el catálogo y refresca la ventana. Así la cobertura y la hora de la última
  /// sincronización del indicador global se actualizan sin que el usuario toque nada
  Future<void> onReconnected() async {
    if (state.isLoading) return;
    await refresh();
  }
}

final AsyncNotifierProvider<CatalogNotifier, CatalogState> catalogProvider =
    AsyncNotifierProvider<CatalogNotifier, CatalogState>(CatalogNotifier.new);
