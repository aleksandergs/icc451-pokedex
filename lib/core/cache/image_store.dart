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
class ImageStore {
  ImageStore._();

  static final ImageStore instance = ImageStore._();

  static const int maxBytes = 64 * 1024 * 1024;

  /// No se purga en cada descarga; se hace por lotes para no listar el directorio constantemente
  static const int _pruneEveryWrites = 25;

  Directory? _directory;

  final Map<String, String> _memory = <String, String>{};

  int _writesSincePrune = 0;

  Future<Directory> _dir() async {
    final Directory? cached = _directory;
    if (cached != null) return cached;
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
        if (_writesSincePrune >= _pruneEveryWrites) {
          _writesSincePrune = 0;
          await prune();
        }
        return file.path;
      }
    } on Object {
      /// Sin red o fallo del servidor de imágenes: se usa el respaldo.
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
    debugPrint('[Pokedex][imagenes] purgados ${freed ~/ 1024} KB de caché');
  }

  /// Elimina todas las imágenes guardadas (acción explícita del usuario)
  Future<void> clear() async {
    final Directory dir = await _dir();
    _memory.clear();
    _writesSincePrune = 0;
    try {
      if (await dir.exists()) await dir.delete(recursive: true);
    } on Object catch (error) {
      debugPrint('[Pokedex][imagenes] no se pudo borrar la caché: $error');
    }
  }

  /// Tamaño y número de archivos en disco, para mostrarlo en Ajustes
  Future<({int files, int bytes})> stats() async {
    final Directory dir = await _dir();
    int files = 0;
    int bytes = 0;
    await for (final FileSystemEntity entity in dir.list()) {
      if (entity is! File) continue;
      files++;
      bytes += await entity.length();
    }
    return (files: files, bytes: bytes);
  }
}
