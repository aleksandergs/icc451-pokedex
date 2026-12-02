import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../../../../core/widgets/pokemon_artwork.dart';
import '../../favorites/presentation/favorite_button.dart';
import '../../settings/domain/view_mode.dart';
import '../domain/pokemon.dart';

/// Tarjeta del pokemon con su numero, imagen, nombre y tipos.
class PokemonCard extends ConsumerWidget {
  const PokemonCard({
    required this.pokemon,
    required this.viewMode,
    this.onTap,
    this.heroTag,
    super.key,
  });

  final PokemonSummary pokemon;
  final ViewMode viewMode;

  /// Abre el detalle del Pokémon
  final VoidCallback? onTap;

  /// Etiqueta del `Hero` que comparte la imagen con el detalle. Debe ser única
  /// por pantalla: el catálogo y los favoritos conviven en el mismo árbol
  final String? heroTag;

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

  /// Imagen compartida con el detalle mediante `Hero`
  Widget _artwork() {
    final Widget artwork = PokemonArtwork(pokemonId: pokemon.id, size: 84);
    final String? tag = heroTag;
    return tag == null ? artwork : Hero(tag: tag, child: artwork);
  }

  Widget buildGrid(ThemeData theme, bool isFavorite) {
    return Semantics(
      container: true,
      label: '${pokemon.formattedDex} ${pokemon.localizedName("es")}',
      child: Card(
        child: InkWell(
          onTap: onTap,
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
                    Expanded(child: Center(child: _artwork())),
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
      ),
    );
  }

  Widget buildList(ThemeData theme, bool isFavorite) {
    return Semantics(
      container: true,
      label: '${pokemon.formattedDex} ${pokemon.localizedName("es")}',
      child: Card(
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                _artwork(),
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
      ),
    );
  }
}
