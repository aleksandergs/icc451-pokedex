import 'package:flutter/material.dart';

/// Mantiene un subárbol maquetado y pintado pero fuera de la vista.
/// Es lo que necesita `RepaintBoundary.toImage`: el widget tiene que existir en el árbol y haberse
/// pintado al menos una vez, pero no debe ocupar espacio en pantalla ni capturar toques. Se usa
/// para la tarjeta que se exporta como PNG in obligar al usuario a hacer scroll hasta ella.
class ShareCardHost extends StatelessWidget {
  const ShareCardHost({
    required this.boundaryKey,
    required this.child,
    super.key,
  });

  /// Clave del `RepaintBoundary` que se pasa a `toImage`
  final GlobalKey boundaryKey;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    /// Fuera de la pantalla, sin influir en el layout del resto
    return Positioned(
      left: 0,
      top: 0,
      child: Transform.translate(
        offset: const Offset(-10000, -10000),
        child: IgnorePointer(
          child: RepaintBoundary(
            key: boundaryKey,
            child: child,
          ),
        ),
      ),
    );
  }
}
