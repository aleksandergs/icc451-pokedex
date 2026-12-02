import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/strings.dart';
import '../../../../app/providers.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../../core/widgets/pokemon_artwork.dart';
import '../../settings/domain/view_mode.dart';
import '../domain/pokemon.dart';

/// Tarjeta del pokemon con su numero, imagen, nombre y tipos.
class PokemonCard extends ConsumerWidget {
  const PokemonCard({required this.pokemon, required this.viewMode, super.key});

  final PokemonSummary pokemon;
  final ViewMode viewMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);

    /// Mientras el stream no emitió se usa el valor que vino de la consulta (el
    /// catálogo ya hace `LEFT JOIN favorite`) para no parpadear
    final Set<int>? ids = ref.watch(favoriteIdsProvider).value;
    final bool isFavorite = ids?.contains(pokemon.id) ?? pokemon.isFavorite;

    return (viewMode == ViewMode.grid)
        ? buildGrid(theme, isFavorite)
        : buildList(theme, isFavorite);
  }

  Widget buildGrid(ThemeData theme, bool isFavorite) {
    return Semantics(
      container: true,
      label: '${pokemon.formattedDex} ${pokemon.localizedName("es")}',
      child: Card(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    pokemon.formattedDex,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      letterSpacing: 0.6,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: PokemonArtwork(pokemonId: pokemon.id, size: 84),
                    ),
                  ),
                  Text(
                    pokemon.localizedName("es"),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: pokemon.types
                        .map(
                          (PokeType type) =>
                              TypeChip(type: type.name, dense: true),
                        )
                        .toList(growable: false),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: FavoriteButton(
                pokemonId: pokemon.id,
                isFavorite: isFavorite,
                dense: true,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildList(ThemeData theme, bool isFavorite) {
    return Semantics(
      container: true,
      label: '${pokemon.formattedDex} ${pokemon.localizedName("es")}',
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              PokemonArtwork(pokemonId: pokemon.id, size: 84),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      pokemon.formattedDex,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        letterSpacing: 0.6,
                      ),
                    ),
                    Text(
                      pokemon.localizedName("es"),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 4,
                      runSpacing: 4,
                      children: pokemon.types
                          .map(
                            (PokeType type) =>
                                TypeChip(type: type.name, dense: true),
                          )
                          .toList(growable: false),
                    ),
                  ],
                ),
              ),
              FavoriteButton(pokemonId: pokemon.id, isFavorite: isFavorite),
            ],
          ),
        ),
      ),
    );
  }
}

/// Corazón que alterna el favorito con una microinteracción
class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({
    required this.pokemonId,
    required this.isFavorite,
    this.dense = false,
    super.key,
  });

  final int pokemonId;
  final bool isFavorite;
  final bool dense;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String label = isFavorite
        ? AppStrings.removeFavorite
        : AppStrings.addFavorite;

    return IconButton(
      tooltip: label,
      iconSize: dense ? 20 : 24,
      onPressed: () async {
        try {
          await ref.read(favoritesRepositoryProvider).toggle(pokemonId);
        } on Object catch (error) {
          debugPrint('[Pokedex][favoritos] $error');
        }
      },
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        transitionBuilder: (Widget child, Animation<double> animation) =>
            ScaleTransition(scale: animation, child: child),
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          key: ValueKey<bool>(isFavorite),
          color: isFavorite ? Theme.of(context).colorScheme.error : null,
        ),
      ),
    );
  }
}
