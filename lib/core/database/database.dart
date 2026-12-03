import 'dart:async';
import 'dart:convert';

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
    PokemonAbilityTable,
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
  int get schemaVersion => 5;

  /// Sin el pragma sqlite no borra en cascada
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async => m.createAll(),
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) await _upgradeToV2(m);
      if (from < 3) await _upgradeToV3(m);
      if (from < 4) await _upgradeToV4(m);
      if (from < 5) await _upgradeToV5(m);
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// v1 -> v2: columnas del detalle, estadísticas normalizadas y tabla de eficacia
  Future<void> _upgradeToV2(Migrator m) async {
    await _addMissingPokemonColumns(m);
    await _createTableIfMissing(m, pokemonStat);
    await _createTableIfMissing(m, typeEfficacy);
  }

  /// v2 -> v3: trivia y logros
  Future<void> _upgradeToV3(Migrator m) async {
    await _createTableIfMissing(m, triviaResult);
    await _createTableIfMissing(m, triviaAnswer);
    await _createTableIfMissing(m, achievement);
  }

  /// v3 -> v4: repara bases que quedaron a medias
  ///
  /// Una migración anterior pudo marcar la versión como actual sin haber añadido
  /// todas las columnas (el `addColumn` fallaba y el error se descartaba). Esta
  /// pasada vuelve a comparar el esquema real con el declarado y añade lo que
  /// falte, sin tocar los datos ya guardados.
  Future<void> _upgradeToV4(Migrator m) async {
    await _addMissingPokemonColumns(m);
    await _createTableIfMissing(m, pokemonStat);
    await _createTableIfMissing(m, typeEfficacy);
    await _createTableIfMissing(m, triviaResult);
    await _createTableIfMissing(m, triviaAnswer);
    await _createTableIfMissing(m, achievement);
  }

  /// v4 -> v5: tabla normalizada de habilidades (filtro por habilidad)
  Future<void> _upgradeToV5(Migrator m) async {
    await _createTableIfMissing(m, pokemonAbilityTable);

    await _backfillAbilities();

    await _resetCatalogCursor();
  }

  /// Pone el cursor de indexación a cero para que la próxima sincronización
  /// vuelva a leer el catálogo con la consulta actual
  Future<void> _resetCatalogCursor() async {
    final List<QueryRow> rows = await customSelect(
      "SELECT resource FROM sync_state WHERE resource = 'pokedex'",
    ).get();
    if (rows.isEmpty) return;

    /// El estado también vuelve a `cached`: con `exhausted`, `_ensureSession`
    /// marca el remoto como agotado y la ingesta no pide ni un lote, así que el
    /// cursor en cero no serviría de nada.
    await customUpdate(
      "UPDATE sync_state SET next_page = '0', status = 'cached' "
      "WHERE resource = 'pokedex'",
      updates: <ResultSetImplementation<dynamic, dynamic>>{syncState},
    );
    debugPrint('[Pokedex][migración] cursor del catálogo reiniciado');
  }

  /// Copia `abilities_json` a `pokemon_ability` para las filas que aún no
  /// tengan habilidades normalizadas. Es idempotente: si ya hay filas, no
  /// duplica nada (la clave primaria es `(pokemon_id, ability_name)`).
  Future<void> _backfillAbilities() async {
    final List<QueryRow> rows = await customSelect(
      'SELECT id, abilities_json FROM pokemon '
      "WHERE abilities_json IS NOT NULL AND abilities_json != '' "
      'AND NOT EXISTS (SELECT 1 FROM pokemon_ability pa '
      'WHERE pa.pokemon_id = pokemon.id)',
    ).get();

    int restored = 0;
    for (final QueryRow row in rows) {
      final Object? raw = row.data['abilities_json'];
      final List<dynamic> abilities = _decodeAbilities(raw);
      if (abilities.isEmpty) continue;

      final int pokemonId = row.read<int>('id');
      for (int i = 0; i < abilities.length; i++) {
        final dynamic entry = abilities[i];
        if (entry is! Map) continue;
        final String name = '${entry['name'] ?? ''}';
        if (name.isEmpty) continue;
        await customInsert(
          'INSERT OR IGNORE INTO pokemon_ability '
          '(pokemon_id, ability_name, name_es, name_en, is_hidden, slot) '
          'VALUES (?, ?, ?, ?, ?, ?)',
          variables: <Variable<Object>>[
            Variable<int>(pokemonId),
            Variable<String>(name),
            Variable<String>('${entry['nameEs'] ?? ''}'),
            Variable<String>('${entry['nameEn'] ?? ''}'),
            Variable<int>(entry['isHidden'] == true ? 1 : 0),
            Variable<int>(i + 1),
          ],
        );
        restored++;
      }
    }

    if (restored > 0) {
      debugPrint('[Pokedex][migración] habilidades normalizadas: $restored');
    }
  }

  static List<dynamic> _decodeAbilities(Object? raw) {
    if (raw is! String || raw.isEmpty) return const <dynamic>[];
    try {
      final dynamic decoded = jsonDecode(raw);
      return decoded is List ? decoded : const <dynamic>[];
    } on FormatException {
      return const <dynamic>[];
    }
  }

  /// Añade a `pokemon` las columnas declaradas en el código que aún no existan
  Future<void> _addMissingPokemonColumns(Migrator m) async {
    final Set<String> existing = await _columnsOf('pokemon');

    for (final GeneratedColumn<Object> column in pokemon.$columns) {
      if (existing.contains(column.name)) continue;
      await m.addColumn(pokemon, column);
      debugPrint('[Pokedex][migración] columna añadida: ${column.name}');
    }
  }

  /// `m.createTable` revienta si la tabla ya existe, y en una reparación puede existir perfectamente
  Future<void> _createTableIfMissing(Migrator m, TableInfo<Table, dynamic> t) async {
    if (await _tableExists(t.actualTableName)) return;
    await m.createTable(t);
  }

  /// Columnas reales de [table] según SQLite
  Future<Set<String>> _columnsOf(String table) async {
    final List<QueryRow> rows = await customSelect('PRAGMA table_info($table)').get();
    return rows.map((QueryRow row) => row.read<String>('name')).toSet();
  }

  Future<bool> _tableExists(String name) async {
    final QueryRow? row = await customSelect(
      "SELECT name FROM sqlite_master WHERE type = 'table' AND name = ?",
      variables: <Variable<Object>>[Variable<String>(name)],
    ).getSingleOrNull();
    return row != null;
  }

  @override
  Future<void> close() async {
    await _changes.close();
    return super.close();
  }
}
