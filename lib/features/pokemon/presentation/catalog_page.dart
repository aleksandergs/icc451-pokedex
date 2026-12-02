import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:icc451_pokedex/features/pokemon/presentation/filters_sheet.dart';

import '../../../app/localization/strings.dart';
import '../../../app/providers.dart';
import '../../../core/errors/failure.dart';
import '../../../core/sync/sync_state.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../settings/domain/view_mode.dart';
import '../domain/catalog_filter.dart';
import '../domain/pokemon.dart';
import 'catalog_notifier.dart';
import 'pokemon_card.dart';

class CatalogPage extends ConsumerStatefulWidget {
  const CatalogPage({super.key});

  @override
  ConsumerState<CatalogPage> createState() => _CatalogPageState();
}

/// Catalogo/Pokedex
class _CatalogPageState extends ConsumerState<CatalogPage> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  bool _loadMoreScheduled = false;

  @override
  void initState() {
    super.initState();
    _searchController.text = ref.read(catalogFilterProvider).search;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  /// Debounce de 350 ms
  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      ref.read(catalogFilterProvider.notifier).setSearch(value);
    });
  }

  void _scheduleLoadMore() {
    if (_loadMoreScheduled) return;
    _loadMoreScheduled = true;

    WidgetsBinding.instance.addPostFrameCallback((Duration _) {
      _loadMoreScheduled = false;
      if (!mounted) return;

      /// El estado pudo cambiar mientras se esperaba al frame.
      final CatalogState current =
          ref.read(catalogProvider).value ?? const CatalogState();
      if (!current.hasMore ||
          current.loadingMore ||
          current.refreshing ||
          current.downloading) {
        return;
      }

      ref.read(catalogProvider.notifier).loadMore();
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<SyncState>>(syncStateProvider, (
      AsyncValue<SyncState>? previous,
      AsyncValue<SyncState> next,
    ) {
      final bool? wasOnline = previous?.value?.isOnline;
      final bool isOnline = next.value?.isOnline ?? false;
      if (wasOnline == false && isOnline) {
        ref.read(catalogProvider.notifier).onReconnected();
      }
    });

    final AsyncValue<CatalogState> catalog = ref.watch(catalogProvider);
    final CatalogState catalogState = catalog.value ?? const CatalogState();

    /// El brillo real resuelve también el caso `ThemeMode.system`.
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final ViewMode viewMode = ref.watch(catalogViewProvider);
    final CatalogFilter filter = ref.watch(catalogFilterProvider);
    final bool isGrid = viewMode == ViewMode.grid;

    return Scaffold(
      appBar: AppBar(
        title: const Row(children: [Text(AppStrings.appTitle)]),
        actions: <Widget>[
          /// Boton de filtros
          IconButton(
            tooltip: AppStrings.filters,
            onPressed: () => FiltersSheet.show(context),
            icon: Badge(
              isLabelVisible: filter.hasActiveFilters,
              child: const Icon(Icons.tune),
            ),
          ),

          /// Boton de view (grid/list)
          IconButton(
            tooltip: isGrid ? AppStrings.gridView : AppStrings.listView,
            onPressed: () => ref.read(catalogViewProvider.notifier).toggle(),
            icon: Icon(isGrid ? Icons.grid_view : Icons.list),
          ),

          /// Borra la cache local para probar la descarga remota -> local.
          IconButton(
            tooltip: AppStrings.clearCache,
            onPressed: () => _confirmClearCache(context, ref),
            icon: const Icon(Icons.delete_sweep_outlined),
          ),

          /// Boton de light/dark mode
          IconButton(
            tooltip: isDark ? AppStrings.darkMode : AppStrings.lightMode,
            onPressed: () => ref
                .read(themeModeProvider.notifier)
                .setMode(isDark ? ThemeMode.light : ThemeMode.dark),
            icon: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
          ),

          /// Boton de actualizacion de la primera pagina
          IconButton(
            tooltip: AppStrings.refresh,
            onPressed: () => ref.read(catalogProvider.notifier).refresh(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      /// Body: barra de progreso + pokedex.
      body: Column(
        children: <Widget>[
          TextField(
            controller: _searchController,
            onChanged: _onSearchChanged,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: AppStrings.searchHint,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: filter.search.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        ref.read(catalogFilterProvider.notifier).setSearch('');
                      },
                    ),
            ),
          ),

          if (catalogState.refreshing)
            const LinearProgressIndicator(minHeight: 2),

          Expanded(
            child: _buildBody(ref, catalog, catalogState, viewMode, filter),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    WidgetRef ref,
    AsyncValue<CatalogState> catalog,
    CatalogState state,
    ViewMode viewMode,
    CatalogFilter filter,
  ) {
    final List<PokemonSummary> items = state.items;

    /// Sin nada que mostrar: hay que distinguir "falló la carga" de "los
    /// filtros no encontraron coincidencias".
    if (items.isEmpty) {
      if (catalog.isLoading || state.refreshing || state.loadingMore) {
        return const Center(child: CircularProgressIndicator());
      }

      final AppFailure? failure = _failureOf(catalog, state);
      if (failure != null) return _errorView(ref, failure);
      if (catalog.hasError) {
        return _errorView(
          ref,
          const AppFailure(FailureType.local),
          retry: () => ref.read(catalogProvider.notifier).refresh(),
        );
      }

      /// Nada descargado todavía: no es un error de filtros.
      if (!filter.hasActiveFilters) {
        return EmptyState(
          icon: Icons.cloud_download_outlined,
          title: AppStrings.emptyCatalogTitle,
          message: AppStrings.emptyCatalogMessage,
          actionLabel: AppStrings.retry,
          onAction: () => ref.read(catalogProvider.notifier).refresh(),
        );
      }

      /// Hay filtros y ninguno coincide con lo descargado hasta ahora. Puede
      /// quedar catálogo por explorar, así que se ofrece buscarlo antes de
      /// pedirle al usuario que descarte los filtros.
      return EmptyState(
        icon: Icons.search_off,
        title: AppStrings.noResultsTitle,
        message: AppStrings.noResultsMessage,
        actionLabel: state.hasMore
            ? AppStrings.searchMore
            : AppStrings.clearFilters,
        actionIcon: state.hasMore
            ? Icons.expand_more
            : Icons.filter_alt_off_outlined,
        onAction: state.hasMore
            ? () => ref.read(catalogProvider.notifier).retryLoadMore()
            : () => ref.read(catalogFilterProvider.notifier).clear(),
      );
    }

    final bool isGrid = viewMode == ViewMode.grid;

    /// Lista con pokemons con refresh al tirar hacia abajo
    return RefreshIndicator(
      onRefresh: () => ref.read(catalogProvider.notifier).refresh(),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final int columns = isGrid
              ? (constraints.maxWidth / 180).floor().clamp(1, 6)
              : 1;

          return NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification scrollInfo) {
              if (scrollInfo.metrics.axis != Axis.vertical) return false;

              final bool reachedEnd =
                  scrollInfo.metrics.pixels >=
                  scrollInfo.metrics.maxScrollExtent - 400;
              if (reachedEnd && state.hasMore && !state.loadingMore) {
                _scheduleLoadMore();
              }
              return false;
            },
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: <Widget>[
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  sliver: SliverGrid.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisSpacing: isGrid ? 8 : 0,
                      crossAxisSpacing: 8,
                      childAspectRatio: 0.8,
                      mainAxisExtent: isGrid ? null : 88,
                    ),
                    itemCount: items.length,
                    itemBuilder: (BuildContext context, int index) {
                      final PokemonSummary pokemon = items[index];
                      return PokemonCard(
                        key: ValueKey<int>(pokemon.id),
                        pokemon: pokemon,
                        viewMode: viewMode,
                      );
                    },
                  ),
                ),
                SliverToBoxAdapter(child: _buildFooter(ref, state)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFooter(WidgetRef ref, CatalogState state) {
    /// Descargar el catálogo completo solo tiene sentido si falta algo, hay red
    /// y no hay otra sincronización en curso
    final bool isOnline = ref.watch(syncStateProvider).value?.isOnline ?? true;
    final bool canDownloadFull =
        state.isPartial && isOnline && !state.loadingMore;

    final Widget content;
    if (state.loadingMore) {
      content = const SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    } else if (state.error != null) {
      final AppFailure failure = state.error!;
      content = Column(
        children: <Widget>[
          Text(_messageFor(failure), textAlign: TextAlign.center),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => state.refreshError
                ? ref.read(catalogProvider.notifier).refresh()
                : ref.read(catalogProvider.notifier).retryLoadMore(),
            icon: const Icon(Icons.refresh),
            label: const Text(AppStrings.retry),
          ),
        ],
      );
    } else if (state.downloading) {
      content = Column(
        children: <Widget>[
          const LinearProgressIndicator(minHeight: 2),
          const SizedBox(height: 8),
          Text(
            AppStrings.catalogCoverage(
              state.coverage.local,
              state.coverage.remote,
            ),
          ),
        ],
      );
    } else if (!state.hasMore) {
      content = const Text(AppStrings.endOfCatalog);
    } else {
      /// Botón manual: el scroll infinito se dispara 400 px antes del final,
      /// pero con filtros puede quedar una lista corta sin scroll que lo active.
      content = OutlinedButton.icon(
        onPressed: () => ref.read(catalogProvider.notifier).loadMore(),
        icon: const Icon(Icons.expand_more),
        label: const Text(AppStrings.loadMore),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        children: <Widget>[
          Center(child: content),
          if (canDownloadFull) ...<Widget>[
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: state.downloading
                  ? null
                  : () => ref.read(catalogProvider.notifier).downloadCatalog(),
              icon: const Icon(Icons.cloud_download_outlined),
              label: const Text(AppStrings.downloadAll),
            ),
          ],
        ],
      ),
    );
  }

  AppFailure? _failureOf(AsyncValue<CatalogState> catalog, CatalogState state) {
    final Object? error = catalog.error;
    if (error is AppFailure) return error;
    return state.error;
  }

  /// Mensaje según el tipo de fallo: no todos los errores son "sin conexión".
  String _messageFor(AppFailure failure) => switch (failure.type) {
    FailureType.noConnection => AppStrings.errorOffline,
    FailureType.timeout => AppStrings.errorTimeout,
    FailureType.local => AppStrings.errorLocal,
    _ => AppStrings.errorService,
  };

  Widget _errorView(WidgetRef ref, AppFailure failure, {VoidCallback? retry}) =>
      ErrorState(
        title: AppStrings.errorTitle,
        message: _messageFor(failure),
        retryLabel: AppStrings.retry,
        onRetry: retry ?? () => ref.read(catalogProvider.notifier).refresh(),
        icon: failure.type == FailureType.local
            ? Icons.storage_outlined
            : Icons.cloud_off_outlined,
      );

  Future<void> _confirmClearCache(BuildContext context, WidgetRef ref) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text(AppStrings.clearCacheTitle),
        content: const Text(AppStrings.clearCacheMessage),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(AppStrings.clearCacheConfirm),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    await ref.read(catalogProvider.notifier).clearCache();
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text(AppStrings.cacheCleared)));
    }
  }
}
