import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Cómo terminó el intento de compartir
enum ShareOutcome {
  /// Se abrió la hoja de compartir del sistema
  shared,

  /// No hay hoja de compartir (escritorio): el PNG quedó guardado en disco
  savedToFile,

  /// No se pudo componer o guardar la imagen
  failed,
}

/// Resultado de exportar una tarjeta: qué pasó y, si se guardó, dónde
class ShareResult {
  const ShareResult(this.outcome, {this.path});

  final ShareOutcome outcome;
  final String? path;
}

/// Convierte un subárbol ya pintado en un PNG y lo comparte
/// Toda la lógica de plataforma vive aquí para que la pantalla de detalle solo se encargue de la tarjeta y del botón
class ShareCardService {
  const ShareCardService();

  /// Comparte el contenido de [key] como PNG.
  Future<ShareResult> shareBoundary(
    GlobalKey key, {
    required String fileNamePrefix,
    String? text,
  }) async {
    final Uint8List? bytes = await captureBoundary(key);
    if (bytes == null) return const ShareResult(ShareOutcome.failed);

    final String fileName = '$fileNamePrefix.png';

    /// `share_plus` no cubre escritorio en todas las plataformas: en ese caso
    /// se deja el PNG en un archivo y la pantalla avisa dónde está.
    if (!_canShareFiles) {
      final String? path = await savePng(bytes, fileName);
      return ShareResult(
        path == null ? ShareOutcome.failed : ShareOutcome.savedToFile,
        path: path,
      );
    }

    try {
      await SharePlus.instance.share(
        ShareParams(
          files: <XFile>[
            XFile.fromData(
              bytes,
              mimeType: 'image/png',
              name: fileName,
            ),
          ],
          text: text,
        ),
      );
      return const ShareResult(ShareOutcome.shared);
    } on Object {
      final String? path = await savePng(bytes, fileName);
      return ShareResult(
        path == null ? ShareOutcome.failed : ShareOutcome.savedToFile,
        path: path,
      );
    }
  }

  /// Compone el `RepaintBoundary` de [key] y devuelve los bytes del PNG.
  /// `null` si el widget aún no se pintó, si está fuera del árbol o si el
  /// motor no pudo producir la imagen
  Future<Uint8List?> captureBoundary(
    GlobalKey key, {
    double pixelRatio = 3,
  }) async {
    final RenderObject? object = key.currentContext?.findRenderObject();
    if (object is! RenderRepaintBoundary) return null;
    if (object.debugNeedsPaint) {
      /// El primer frame todavía no se ha pintado y `toImage` lanzaría. Se
      /// espera al final del frame, pero con límite: si nadie está pintando
      /// (por ejemplo dentro de una prueba) no tiene sentido bloquearse
      try {
        await WidgetsBinding.instance.endOfFrame.timeout(
          const Duration(milliseconds: 300),
        );
      } on Object {
        /// Sin frame disponible: se intenta la captura igualmente
      }
      if (object.debugNeedsPaint) return null;
    }

    try {
      final ui.Image image = await object.toImage(pixelRatio: pixelRatio);
      final ByteData? data = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );

      /// Se libera la copia en memoria del motor; el PNG ya está en `data`
      image.dispose();
      return data?.buffer.asUint8List();
    } on Object {
      return null;
    }
  }

  /// Escribe el PNG en la carpeta de documentos de la app y devuelve la ruta
  Future<String?> savePng(Uint8List bytes, String fileName) async {
    try {
      final Directory dir = await _outputDirectory();
      final File file = File(p.join(dir.path, fileName));
      await file.writeAsBytes(bytes, flush: true);
      return file.path;
    } on Object {
      return null;
    }
  }

  /// Escritorio y web no tienen hoja de compartir con archivos
  bool get _canShareFiles => Platform.isAndroid || Platform.isIOS || Platform.isMacOS;

  Future<Directory> _outputDirectory() async {
    final Directory base = await getApplicationDocumentsDirectory();
    final Directory dir = Directory(p.join(base.path, 'shared'));
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }
}
