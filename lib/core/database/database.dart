import 'dart:async';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart' show debugPrint;

import 'tables.dart';

import 'dart:io';

import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

/// Database local usando drift
@DriftDatabase(
  tables: <Type>[
    Pokemon,
    TypeTable,
    PokemonType,
    Favorite,
    SyncState,
    PokemonStat,
    TypeEfficacy,
    TriviaResult,
    TriviaAnswer,
    Achievement,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  final StreamController<int> _changes = StreamController<int>.broadcast();
  int _revision = 0;

  /// Broadcast cada vez que se realiza una escritura.
  Stream<int> get changes => _changes.stream;

  int get revision => _revision;

  void notifyChanged() {
    if (_changes.isClosed) return;
    _revision++;
    _changes.add(_revision);
  }

  static Future<AppDatabase> open({String? databaseName}) async {
    final Directory folder = await getApplicationSupportDirectory();
    return openAt(p.join(folder.path, databaseName ?? 'pokedex.db'));
  }

  static Future<AppDatabase> openAt(String dbPath) async {
    return AppDatabase(NativeDatabase.createInBackground(File((dbPath))));
  }

  Future<T> writeTransaction<T>(Future<T> Function() action) async {
    final T result = await transaction<T>(action);
    notifyChanged();
    return result;
  }

  @override
  int get schemaVersion => 3;

  /// Sin el pragma sqlite no borra en cascada
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async => m.createAll(),
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) await _upgradeToV2(m);
      if (from < 3) await _upgradeToV3(m);
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// v1 -> v2: columnas del detalle, estadísticas normalizadas y tabla de eficacia
  Future<void> _upgradeToV2(Migrator m) async {
    const List<String> existing = <String>[
      'id',
      'name',
      'species_id',
      'pokedex_number',
      'generation_id',
      'generation_name',
      'updated_at',
      'types_json',
    ];

    for (final GeneratedColumn<Object> column in pokemon.$columns) {
      if (existing.contains(column.name)) continue;
      try {
        await m.addColumn(pokemon, column);
      } on Object catch (error) {
        debugPrint('[Pokedex][migración] columna ${column.name}: $error');
      }
    }

    await m.createTable(pokemonStat);
    await m.createTable(typeEfficacy);
  }

  /// v2 -> v3: trivia y logros
  Future<void> _upgradeToV3(Migrator m) async {
    await m.createTable(triviaResult);
    await m.createTable(triviaAnswer);
    await m.createTable(achievement);
  }

  @override
  Future<void> close() async {
    await _changes.close();
    return super.close();
  }
}
