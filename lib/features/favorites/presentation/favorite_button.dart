import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/localization/strings.dart';
import '../../../app/providers.dart';

/// Corazón que alterna el favorito con una microinteracción
class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({
    required this.pokemonId,
    required this.isFavorite,
    this.dense = false,
    this.color,
    super.key,
  });

  final int pokemonId;
  final bool isFavorite;
  final bool dense;

  /// Color del icono. En cabeceras con fondo de color se pasa el color legible
  /// del tipo para mantener el contraste
  final Color? color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String label = isFavorite
        ? AppStrings.removeFavorite
        : AppStrings.addFavorite;
    final Color activeColor = color ?? Theme.of(context).colorScheme.error;

    return IconButton(
      tooltip: label,
      iconSize: dense ? 20 : 24,
      color: color,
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

        /// La clave dispara la animación al cambiar el estado
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          key: ValueKey<bool>(isFavorite),
          color: isFavorite ? activeColor : color,
        ),
      ),
    );
  }
}
