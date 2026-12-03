import 'dart:io';

import 'package:flutter/material.dart';

import '../cache/image_store.dart';
import '../../app/localization/strings.dart';
import '../network/pokeapi_urls.dart';

/// Imagen de un Pokemon con cache en disco y recurso de respaldo.
/// La cadena de respaldo es artwork oficial -> sprite -> icono de imagen no disponible.
/// Con [shiny] se intenta primero el artwork shiny y se degrada al normal
/// Con [silhouette] la imagen se pinta como una silueta opaca
class PokemonArtwork extends StatefulWidget {
  const PokemonArtwork({
    required this.pokemonId,
    this.size,
    this.shiny = false,
    this.silhouette = false,
    super.key,
  });

  final int pokemonId;
  final double? size;
  final bool shiny;
  final bool silhouette;

  @override
  State<PokemonArtwork> createState() => _PokemonArtworkState();
}

class _PokemonArtworkState extends State<PokemonArtwork> {
  late Future<String?> _future;

  @override
  void initState() {
    super.initState();
    _future = _resolve();

    /// Si se vacía la caché de imágenes, las tarjetas ya construidas se quedaron
    /// con el recurso de respaldo: se vuelve a resolver para que la imagen
    /// aparezca sin tener que reiniciar la app
    ImageStore.instance.addListener(_onStoreChanged);
  }

  @override
  void dispose() {
    ImageStore.instance.removeListener(_onStoreChanged);
    super.dispose();
  }

  void _onStoreChanged() {
    if (!mounted) return;
    setState(() => _future = _resolve());
  }

  @override
  void didUpdateWidget(PokemonArtwork oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pokemonId != widget.pokemonId ||
        oldWidget.shiny != widget.shiny) {
      _future = _resolve();
    }
  }

  Future<String?> _resolve() async {
    final List<String> urls = <String>[
      if (widget.shiny) PokeApiUrls.artworkShiny(widget.pokemonId),
      PokeApiUrls.artwork(widget.pokemonId),
      PokeApiUrls.sprite(widget.pokemonId),
    ];
    for (final String url in urls) {
      final String? path = await ImageStore.instance.resolve(url);
      if (path != null) return path;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final double side = widget.size ?? 96;

    /// Se decodifica al tamaño en píxeles que se va a pintar, no a
    /// la resolución completa del artwork (~475×475)
    final double dpr = MediaQuery.maybeDevicePixelRatioOf(context) ?? 1;
    final int? decodeSide = side <= 0 ? null : (side * dpr).round();

    return SizedBox(
      width: side,
      height: side,
      child: FutureBuilder<String?>(
        future: _future,
        builder: (BuildContext context, AsyncSnapshot<String?> snapshot) {
          final String? path = snapshot.data;
          if (path == null) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(
                child: SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              );
            }
            return _ImageFallback(size: side);
          }

          final Widget image = Image.file(
            File(path),
            width: side,
            height: side,
            fit: BoxFit.contain,
            cacheWidth: decodeSide,
            cacheHeight: decodeSide,
            errorBuilder: (
              BuildContext context,
              Object error,
              StackTrace? stackTrace,
            ) => _ImageFallback(size: side),
          );

          /// `srcIn` respeta el canal alfa del PNG: queda la silueta con el
          /// fondo transparente, sin pintar el rectángulo completo
          if (!widget.silhouette) return image;
          return ColorFiltered(
            colorFilter: ColorFilter.mode(
              Theme.of(context).colorScheme.onSurface,
              BlendMode.srcIn,
            ),
            child: image,
          );
        },
      ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: AppStrings.imageUnavailable,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Icon(
          Icons.image_not_supported_outlined,
          size: size * 0.4,
          color: scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
