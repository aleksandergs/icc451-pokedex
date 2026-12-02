import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/localization/strings.dart';
import '../../../app/providers.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../pokemon/domain/pokemon.dart';
import '../../pokemon/presentation/detail_page.dart';
import '../../pokemon/presentation/pokemon_card.dart';
import '../../settings/domain/view_mode.dart';
import '../../settings/presentation/app_bar_actions.dart';

/// Pantalla dedicada de favoritos
/// Lee de SQLite, así que funciona sin conexión y se actualiza sola cuando se
/// marca o desmarca un favorito desde cualquier otra pantalla
class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<PokemonSummary>> favorites = ref.watch(
      favoritesProvider,
    );
    final ViewMode viewMode = ref.watch(catalogViewProvider);
    final List<PokemonSummary> items =
        favorites.value ?? const <PokemonSummary>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.favoritesTab),
        actions: const <Widget>[ViewModeButton(), ThemeModeButton()],
      ),
      body: switch (favorites) {
        /// Primer lectura de la base: no hay nada que decidir todavía
        AsyncValue<List<PokemonSummary>>(isLoading: true, value: null) =>
          const Center(child: CircularProgressIndicator()),
        AsyncValue<List<PokemonSummary>>(hasError: true) => ErrorState(
          title: AppStrings.errorTitle,
          message: AppStrings.errorLocal,
          retryLabel: AppStrings.retry,
          onRetry: () => ref.invalidate(favoritesProvider),
          icon: Icons.storage_outlined,
        ),
        _ when items.isEmpty => const EmptyState(
          icon: Icons.favorite_border,
          title: AppStrings.favoritesEmptyTitle,
          message: AppStrings.favoritesEmptyMessage,
        ),
        _ => _FavoritesGrid(items: items, viewMode: viewMode),
      },
    );
  }
}

/// grid/lista de favoritos con el mismo alto de fila que el catálogo, para
/// que el cambio de vista sea consistente entre pantallas
class _FavoritesGrid extends StatelessWidget {
  const _FavoritesGrid({required this.items, required this.viewMode});

  final List<PokemonSummary> items;
  final ViewMode viewMode;

  @override
  Widget build(BuildContext context) {
    final bool isGrid = viewMode == ViewMode.grid;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final int columns = isGrid
            ? (constraints.maxWidth / 180).floor().clamp(1, 6)
            : 1;

        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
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
            final String heroTag = 'favorite-${pokemon.id}';
            return PokemonCard(
              key: ValueKey<int>(pokemon.id),
              pokemon: pokemon,
              viewMode: viewMode,
              heroTag: heroTag,
              onTap: () =>
                  DetailPage.open(context, pokemon: pokemon, heroTag: heroTag),
            );
          },
        );
      },
    );
  }
}
