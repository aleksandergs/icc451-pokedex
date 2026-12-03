import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Cache de imágenes en disco, acotada
/// Los sprites se guardan como archivos porque el `ImageCache` de Flutter solo
/// vive en memoria y se vacía al cerrar la app. Para que la caché no crezca sin
/// límite se lleva un presupuesto de bytes y, al superarlo, se eliminan los
/// archivos menos usados recientemente (mtime más antiguo).
///
/// Notifica a sus oyentes cuando se vacía: las pantallas que ya intentaron
/// cargar una imagen y se quedaron con el respaldo tienen que volver a probar.
/// Para el tamaño en disco hay [revision], que cambia con las descargas: leer el
/// directorio en cada escritura sería caro y no se puede hacer una sola vez,
/// porque la caché crece mientras la app está en uso.
class ImageStore extends ChangeNotifier {
  ImageStore._();

  static final ImageStore instance = ImageStore._();

  static const int maxBytes = 64 * 1024 * 1024;

  /// No se purga en cada descarga; se hace por lotes para no listar el directorio constantemente
  static const int _pruneEveryWrites = 25;

  /// Tampoco se recuenta el tamaño en cada descarga, por el mismo motivo
  static const int _statsEveryWrites = 10;

  Directory? _directory;

  final Map<String, String> _memory = <String, String>{};

  int _writesSincePrune = 0;

  int _writesSinceStats = 0;

  /// Cambia cuando el contenido del directorio ya no es el que se contó la
  /// última vez. La pantalla de Ajustes lo observa para mostrar el tamaño real
  final ValueNotifier<int> revision = ValueNotifier<int>(0);

  /// Solo para pruebas: apunta la caché a un directorio temporal
  @visibleForTesting
  void debugUseDirectory(Directory? directory) {
    _directory = directory;
    _memory.clear();
  }

  void _bumpRevision({bool force = false}) {
    _writesSinceStats++;
    if (!force && _writesSinceStats < _statsEveryWrites) return;
    _writesSinceStats = 0;
    revision.value++;
  }

  Future<Directory> _dir() async {
    final Directory? cached = _directory;

    /// Se comprueba que siga existiendo y se recrea si hizo falta: si la carpeta
    /// desaparece, escribir en la ruta antigua falla y la imagen quedaría sin
    /// guardar para siempre
    if (cached != null) {
      if (!await cached.exists()) await cached.create(recursive: true);
      return cached;
    }

    final Directory support = await getApplicationSupportDirectory();
    final Directory dir = Directory(p.join(support.path, 'sprites'));
    if (!await dir.exists()) await dir.create(recursive: true);
    _directory = dir;
    return dir;
  }

  Future<String?> resolve(String url) async {
    final String? cached = _memory[url];
    if (cached != null && await File(cached).exists()) return cached;

    final Directory dir = await _dir();
    final String fileName =
        '${url.hashCode.toRadixString(16)}_${p.url.basename(Uri.parse(url).path)}';
    final File file = File(p.join(dir.path, fileName));

    if (await file.exists()) {
      /// Se toca el archivo para que la purga lo considere reciente
      unawaited(file.setLastModified(DateTime.now()));
      _memory[url] = file.path;
      return file.path;
    }

    try {
      final http.Response response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 15));
      if (response.statusCode == 200 && response.bodyBytes.isNotEmpty) {
        await file.writeAsBytes(response.bodyBytes, flush: true);
        _memory[url] = file.path;
        _writesSincePrune++;
        _bumpRevision();
        if (_writesSincePrune >= _pruneEveryWrites) {
          _writesSincePrune = 0;
          await prune();
        }
        return file.path;
      }
    } on Object catch (error) {
      debugPrint('[Pokedex][imagenes] no se pudo guardar $url: $error');
    }
    return null;
  }

  /// Borra las imágenes menos usadas hasta volver al presupuesto
  Future<void> prune() async {
    final Directory dir = await _dir();

    final List<File> files = <File>[];
    int total = 0;
    await for (final FileSystemEntity entity in dir.list()) {
      if (entity is! File) continue;
      final FileStat stat = await entity.stat();
      total += stat.size;
      files.add(entity);
    }
    if (total <= maxBytes) return;

    /// El más antiguo primero: el acceso actualiza el mtime
    files.sort(
      (File a, File b) =>
          a.statSync().modified.compareTo(b.statSync().modified),
    );

    int freed = 0;
    for (final File file in files) {
      if (total - freed <= maxBytes) break;
      try {
        freed += await file.length();
        await file.delete();
      } on Object catch (error) {
        debugPrint('[Pokedex][imagenes] no se pudo purgar ${file.path}: $error');
      }
    }
    _memory.clear();
    _writesSincePrune = 0;
    debugPrint('[Pokedex][imagenes] purgados ${freed ~/ 1024} KB de caché');

    /// El tamaño en disco acaba de bajar: Ajustes tiene que volver a leerlo
    if (freed > 0) _bumpRevision(force: true);
  }

  /// Elimina todas las imágenes guardadas (acción explícita del usuario)
  Future<void> clear() async {
    final Directory dir = await _dir();
    _memory.clear();
    _writesSincePrune = 0;

    try {
      if (await dir.exists()) {
        await for (final FileSystemEntity entity in dir.list()) {
          try {
            await entity.delete(recursive: true);
          } on Object catch (error) {
            debugPrint('[Pokedex][imagenes] no se pudo borrar ${entity.path}: $error');
          }
        }
      } else {
        await dir.create(recursive: true);
      }
    } on Object catch (error) {
      debugPrint('[Pokedex][imagenes] no se pudo borrar la caché: $error');
    }

    _bumpRevision(force: true);

    /// Las tarjetas que ya resolvieron a `null` no lo vuelven a intentar solas
    notifyListeners();
  }

  /// Tamaño y número de archivos en disco, para mostrarlo en Ajustes
  Future<({int files, int bytes})> stats() async {
    final Directory dir = await _dir();
    int files = 0;
    int bytes = 0;

    /// `list()` lanza si el directorio desaparece entre la comprobación de
    /// `_dir()` y la lectura: la caché se puede vaciar desde Ajustes a la vez
    try {
      await for (final FileSystemEntity entity in dir.list()) {
        if (entity is! File) continue;
        files++;
        bytes += await entity.length();
      }
    } on Object catch (error) {
      debugPrint('[Pokedex][imagenes] no se pudo medir la caché: $error');
    }
    return (files: files, bytes: bytes);
  }
}
