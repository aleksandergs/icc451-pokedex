import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/localization/strings.dart';
import '../../../app/providers.dart';
import '../../../app/theme/theme_provider.dart';
import '../../../core/errors/failure.dart';
import '../../../core/sync/sync_state.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../settings/presentation/catalog_view_provider.dart';
import '../domain/pokemon.dart';
import 'catalog_notifier.dart';
import 'pokemon_card.dart';

/// Catalogo/Pokedex
class CatalogPage extends ConsumerWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /// Al recuperar la conexion reanudamos la carga
    ref.listen<AsyncValue<SyncState>>(syncStateProvider, (
      AsyncValue<SyncState>? previous,
      AsyncValue<SyncState> next,
    ) {
      final bool wasOnline = previous?.value?.isOnline ?? false;
      final bool isOnline = next.value?.isOnline ?? false;
      if (!wasOnline && isOnline) {
        ref.read(catalogProvider.notifier).onReconnected();
      }
    });

    final AsyncValue<CatalogState> catalog = ref.watch(catalogProvider);
    final CatalogState catalogState = catalog.value ?? const CatalogState();
    final bool isDark = ref.watch(themeModeProvider) == ThemeMode.dark;
    final ViewMode viewMode = ref.watch(catalogViewProvider);
    final bool isGrid = viewMode == ViewMode.grid;

    return Scaffold(
      appBar: AppBar(
        title: const Row(children: [Text(AppStrings.appTitle)]),
        actions: <Widget>[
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
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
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
          if (catalogState.refreshing)
            const LinearProgressIndicator(minHeight: 2),

          Expanded(child: _buildBody(ref, catalog, catalogState, viewMode)),
        ],
      ),
    );
  }

  Widget _buildBody(
    WidgetRef ref,
    AsyncValue<CatalogState> catalog,
    CatalogState state,
    ViewMode viewMode,
  ) {
    final List<PokemonSummary> items = state.items;

    /// Error al leer la db local (sin datos que mostrar)
    if (items.isEmpty) {
      if (catalog.isLoading || state.refreshing) {
        return const Center(child: CircularProgressIndicator());
      }

      final AppFailure? failure = _failureOf(catalog, state);
      if (failure != null) {
        return ErrorState(
          title: AppStrings.errorTitle,
          message: failure.isConnectionIssue
              ? AppStrings.errorOffline
              : AppStrings.errorService,
          retryLabel: AppStrings.retry,
          onRetry: () => ref.read(catalogProvider.notifier).refresh(),
        );
      }

      if (catalog.hasError) {
        return ErrorState(
          title: AppStrings.errorTitle,
          message: AppStrings.errorLocal,
          retryLabel: AppStrings.retry,
          onRetry: () => ref.read(catalogProvider.notifier).refresh(),
        );
      }

      return ErrorState(
        title: AppStrings.errorTitle,
        message: AppStrings.errorOffline,
        retryLabel: AppStrings.retry,
        onRetry: () => ref.read(catalogProvider.notifier).refresh(),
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
                ref.read(catalogProvider.notifier).loadMore();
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
    if (state.loadingMore) {
      return const Padding(
        padding: EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    if (state.error != null) {
      final AppFailure failure = state.error!;
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          children: <Widget>[
            Text(
              failure.isConnectionIssue
                  ? AppStrings.errorOffline
                  : AppStrings.errorService,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => state.refreshError
                  ? ref.read(catalogProvider.notifier).refresh()
                  : ref.read(catalogProvider.notifier).retryLoadMore(),
              icon: const Icon(Icons.refresh),
              label: const Text(AppStrings.retry),
            ),
          ],
        ),
      );
    }

    if (!state.hasMore) {
      return const Padding(
        padding: EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Center(child: Text(AppStrings.endOfCatalog)),
      );
    }

    return const SizedBox(height: 24);
  }

  AppFailure? _failureOf(AsyncValue<CatalogState> catalog, CatalogState state) {
    final Object? error = catalog.error;
    if (error is AppFailure) return error;
    return state.error;
  }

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
