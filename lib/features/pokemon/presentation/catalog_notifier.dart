import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../core/errors/failure.dart';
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
    this.localMatches = 0,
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

  /// Filas locales que cumplen el filtro activo.
  final int localMatches;

  /// Cuánto del catálogo remoto está descargado (RF-FIL-05, IND-04).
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
    int? localMatches,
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
    localMatches: localMatches ?? this.localMatches,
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

  /// Filtro con el que se está cargando la ventana.
  CatalogFilter _filter = const CatalogFilter();

  /// Idioma activo: decide qué nombre localizado se usa para ordenar.
  String _languageCode = 'es';

  /// Generación actual de carga; invalida respuestas de operaciones viejas.
  int _generation = 0;

  /// Si aún no conocemos la conectividad, se intenta la red.
  bool get _allowRemote => ref.read(syncStateProvider).value?.isOnline ?? true;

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
    localMatches: page.localMatches,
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

    final CatalogPageResult page = await _loadPage(
      offset: 0,
      limit: catalogPageSize,
    );
    return _stateFromPage(page, consumed: catalogPageSize);
  }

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
    if (_allowRemote && current.items.isNotEmpty) {
      try {
        await _repository.verifyIntegrity(
          pokemonIds: current.items.map((PokemonSummary p) => p.id),
        );
      } on AppFailure catch (error) {
        failure = error;
      } on Object catch (error) {
        failure = AppFailure(FailureType.unknown, message: '$error');
      }
      if (generation != _generation) return;
    }

    try {
      final CatalogPageResult page = await _loadPage(offset: 0, limit: window);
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
      final CatalogPageResult page = await _loadPage(offset: 0, limit: window);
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

    try {
      while (true) {
        final int rows = await _repository.syncCatalogIndex(batches: 1);
        if (generation != _generation) return;

        final CatalogPageResult page = await _loadPage(
          offset: 0,
          limit: window,
          allowRemote: false,
        );
        if (generation != _generation) return;

        state = AsyncData<CatalogState>(
          _stateFromPage(page, consumed: window, downloading: rows > 0),
        );
        if (rows == 0) break;
      }
    } on AppFailure catch (failure) {
      if (generation != _generation) return;
      state = AsyncData<CatalogState>(
        (state.value ?? current).copyWith(downloading: false, error: failure),
      );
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

  /// Cuando la red vuelve, reanuda la carga de la forma más barata posible:
  /// recarga la ventana desde local (que el repositorio alimenta con un lote
  /// del índice) o simplemente quita el error para que el usuario pueda seguir
  /// paginando.
  Future<void> onReconnected() async {
    if (state.isLoading) return;

    final CatalogState? current = state.value;
    if (current == null || current.items.isEmpty) {
      await refresh();
      return;
    }

    if (current.error != null || current.refreshError) {
      state = AsyncData<CatalogState>(
        current.copyWith(clearError: true, refreshing: false),
      );
    }
  }
}

final AsyncNotifierProvider<CatalogNotifier, CatalogState> catalogProvider =
    AsyncNotifierProvider<CatalogNotifier, CatalogState>(CatalogNotifier.new);
