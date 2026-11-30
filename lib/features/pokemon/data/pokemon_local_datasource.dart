import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../../../core/database/database.dart';
import '../../../core/database/tables.dart';
import '../domain/pokemon.dart';
import 'pokemon_dto.dart';

/// Acceso a la base local del catalogo
class PokemonLocalDataSource {
  PokemonLocalDataSource(this._db);

  final AppDatabase _db;

  // ------------------------------- Lecturas -------------------------------

  /// Lista el catalogo ordenado por número de Pokedex
  Future<List<PokemonSummary>> queryCatalog({
    int offset = 0,
    int? limit,
  }) async {
    final List<QueryRow> rows = await _db
        .customSelect(
          'SELECT p.*, (f.pokemon_id IS NOT NULL) AS is_favorite '
          'FROM pokemon p '
          'LEFT JOIN favorite f ON f.pokemon_id = p.id '
          'ORDER BY p.pokedex_number ASC '
          'LIMIT ? OFFSET ?',
          variables: <Variable<Object>>[
            Variable<int>(limit ?? -1),
            Variable<int>(offset),
          ],
          readsFrom: <ResultSetImplementation<HasResultSet, dynamic>>{
            _db.pokemon,
            _db.favorite,
          },
        )
        .get();
    if (rows.isEmpty) return <PokemonSummary>[];

    return rows.map(summaryFromRow).toList(growable: false);
  }

  Future<PokemonSummary?> summaryOf(int id) async {
    final QueryRow? row = await _db
        .customSelect(
          'SELECT p.*, (f.pokemon_id IS NOT NULL) AS is_favorite '
          'FROM pokemon p '
          'LEFT JOIN favorite f ON f.pokemon_id = p.id '
          'WHERE p.id = ?',
          variables: <Variable<Object>>[Variable<int>(id)],
          readsFrom: <ResultSetImplementation<HasResultSet, dynamic>>{
            _db.pokemon,
            _db.favorite,
          },
        )
        .getSingleOrNull();
    return row == null ? null : summaryFromRow(row);
  }

  Future<PokemonDetail?> detailOf(int id) async {
    final PokemonSummary? summary = await summaryOf(id);
    if (summary == null) return null;

    final PokemonData? row = await (_db.select(
      _db.pokemon,
    )..where((Pokemon p) => p.id.equals(id))).getSingleOrNull();
    if (row == null) return null;

    final List<PokemonStatData> statRows = await (_db.select(
      _db.pokemonStat,
    )..where((PokemonStat s) => s.pokemonId.equals(id))).get();
    final Map<String, int> stats = <String, int>{
      for (final PokemonStatData r in statRows) r.stat: r.baseStat,
    };

    /// Los matchups se recalculan con la tabla local: asi funcionan offline.
    final List<TypeEfficacyData> efficacyRows = await _db
        .select(_db.typeEfficacy)
        .get();

    return PokemonDetail(
      summary: summary.copyWith(detailSynced: row.detailSynced == 1),
      heightDecimeters: row.height ?? 0,
      weightHectograms: row.weight ?? 0,
      stats: PokemonStats(stats),
      abilities: decodeList(row.abilitiesJson, abilityFromJson),
      moves: decodeList(row.movesJson, moveFromJson),
      evolution: decodeList<EvolutionNode>(
        row.evolutionJson,
        (dynamic e) => EvolutionNode.fromJson(e as Map<String, dynamic>),
      ),
      variants: decodeList(row.variantsJson, variantFromJson),
      eggGroups: decodeList(row.eggGroupsJson, (dynamic e) => '$e'),
      matchups: computeMatchups(
        decodeList(row.typesJson, (dynamic e) => '${(e as Map)['name']}'),
        <Map<String, Object?>>[
          for (final TypeEfficacyData r in efficacyRows)
            <String, Object?>{
              'damage_type': r.damageType,
              'target_type': r.targetType,
              'factor': r.factor,
            },
        ],
      ),
      genusEs: row.genusEs ?? '',
      genusEn: row.genusEn ?? '',
      flavorEs: row.flavorTextEs ?? '',
      flavorEn: row.flavorTextEn ?? '',
      habitat: row.habitat,
      versionGroup: (row.versionGroup?.isEmpty ?? true)
          ? null
          : row.versionGroup,
    );
  }

  /// Guarda el detalle completo en una única transaccion
  Future<void> upsertDetail(PokemonDto dto) async {
    await _db.writeTransaction(() async {
      await upsertSummaries(<PokemonDto>[dto], notify: false);

      await (_db.update(
        _db.pokemon,
      )..where((Pokemon p) => p.id.equals(dto.id))).write(
        PokemonCompanion(
          abilitiesJson: Value<String?>(
            jsonEncode(
              dto.abilities
                  .map(
                    (PokemonAbility a) => <String, Object?>{
                      'name': a.name,
                      'nameEs': a.nameEs,
                      'nameEn': a.nameEn,
                      'isHidden': a.isHidden,
                      'shortEffect': a.shortEffect,
                    },
                  )
                  .toList(),
            ),
          ),
          movesJson: Value<String?>(
            jsonEncode(
              dto.moves
                  .map(
                    (PokemonMove m) => <String, Object?>{
                      'name': m.name,
                      'level': m.level,
                      'method': m.method,
                      'type': m.typeName,
                      'power': m.power,
                      'pp': m.pp,
                      'accuracy': m.accuracy,
                    },
                  )
                  .toList(),
            ),
          ),
          evolutionJson: Value<String?>(
            jsonEncode(
              dto.evolution.map((EvolutionNode n) => n.toJson()).toList(),
            ),
          ),
          variantsJson: Value<String?>(
            jsonEncode(
              dto.variants
                  .map(
                    (PokemonFormOption v) => <String, Object?>{
                      'id': v.id,
                      'name': v.name,
                      'types': v.types,
                      'isDefault': v.isDefault,
                    },
                  )
                  .toList(),
            ),
          ),
          eggGroupsJson: Value<String?>(jsonEncode(dto.eggGroups)),
          genusEs: Value<String?>(dto.genusEs),
          genusEn: Value<String?>(dto.genusEn),
          flavorTextEs: Value<String?>(dto.flavorEs),
          flavorTextEn: Value<String?>(dto.flavorEn),
          habitat: Value<String?>(dto.habitat),
          versionGroup: Value<String?>(dto.versionGroup),
          detailSynced: const Value<int>(1),
        ),
      );
    });
  }

  /// Ids cuyo contenido local ya no coincide con el hash guardado
  Future<List<int>> idsWithModifiedContent({Iterable<int>? ids}) async {
    final SimpleSelectStatement<$PokemonTable, PokemonData> query = _db.select(
      _db.pokemon,
    )..where((Pokemon p) => p.contentHash.isNotNull());

    if (ids != null) {
      final List<int> targets = ids.toList(growable: false);
      query.where((Pokemon p) => p.id.isIn(targets));
    }

    final List<PokemonData> rows = await query.get();
    final List<int> modified = <int>[];
    for (final PokemonData row in rows) {
      if (contentHash(row) != row.contentHash) modified.add(row.id);
    }
    return modified;
  }

  Future<String?> storedHash(int id) async {
    final PokemonData? row = await (_db.select(
      _db.pokemon,
    )..where((Pokemon p) => p.id.equals(id))).getSingleOrNull();
    return row?.contentHash;
  }

  /// La tabla de eficacia es un conjunto cerrado: se reemplaza entera
  Future<void> saveTypeEfficacy(List<TypeEfficacyData> rows) async {
    await _db.writeTransaction(() async {
      await _db.delete(_db.typeEfficacy).go();
      await _db.batch((Batch batch) {
        for (final TypeEfficacyData row in rows) {
          batch.insert(_db.typeEfficacy, row);
        }
      });
    });
  }

  Future<int> efficacyCount() async {
    final QueryRow row = await _db
        .customSelect('SELECT COUNT(*) AS c FROM type_efficacy')
        .getSingle();
    return row.read<int>('c');
  }

  Future<int> countLocal() async {
    final QueryRow row = await _db
        .customSelect('SELECT COUNT(*) AS c FROM pokemon')
        .getSingle();
    return row.read<int>('c');
  }

  PokemonSummary summaryFromRow(QueryRow row) => PokemonSummary(
    id: row.read<int>('id'),
    name: row.read<String>('name'),
    nameEs: row.readNullable<String>('display_name_es') ?? '',
    nameEn: row.readNullable<String>('display_name_en') ?? '',
    pokedexNumber: row.read<int>('pokedex_number'),
    speciesId: row.read<int>('species_id'),
    types: decodeList(
      row.readNullable<String>('types_json'),
      (dynamic e) => PokeType(
        id: ((e as Map<String, dynamic>)['id'] as num?)?.toInt() ?? 0,
        name: '${e['name']}',
      ),
    ),
    generationId: row.readNullable<int>('generation_id') ?? 0,
    generationName: row.readNullable<String>('generation_name') ?? '',
    totalStats: row.read<int>('total_stats'),
    isFavorite: row.read<int>('is_favorite') == 1,
    detailSynced: row.read<int>('detail_synced') == 1,
    isLegendary: row.read<int>('is_legendary') == 1,
    isMythical: row.read<int>('is_mythical') == 1,
  );

  static PokemonAbility abilityFromJson(dynamic raw) {
    final Map<String, dynamic> json = raw as Map<String, dynamic>;
    return PokemonAbility(
      name: '${json['name']}',
      nameEs: '${json['nameEs'] ?? ''}',
      nameEn: '${json['nameEn'] ?? ''}',
      isHidden: json['isHidden'] as bool? ?? false,
      shortEffect: '${json['shortEffect'] ?? ''}',
    );
  }

  static PokemonMove moveFromJson(dynamic raw) {
    final Map<String, dynamic> json = raw as Map<String, dynamic>;
    return PokemonMove(
      name: '${json['name']}',
      level: (json['level'] as num?)?.toInt() ?? 0,
      method: '${json['method']}',
      typeName: '${json['type']}',
      power: (json['power'] as num?)?.toInt(),
      pp: (json['pp'] as num?)?.toInt(),
      accuracy: (json['accuracy'] as num?)?.toInt(),
    );
  }

  static PokemonFormOption variantFromJson(dynamic raw) {
    final Map<String, dynamic> json = raw as Map<String, dynamic>;
    return PokemonFormOption(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: '${json['name']}',
      types: (json['types'] as List<dynamic>? ?? const <dynamic>[])
          .map((dynamic e) => '$e')
          .toList(growable: false),
      isDefault: json['isDefault'] as bool? ?? false,
    );
  }

  static List<T> decodeList<T>(Object? raw, T Function(dynamic) mapper) {
    if (raw is! String || raw.isEmpty) return <T>[];
    try {
      final dynamic decoded = jsonDecode(raw);
      if (decoded is! List) return <T>[];
      return decoded.map(mapper).toList(growable: false);
    } on FormatException {
      return <T>[];
    }
  }

  static String hashOfDto(PokemonDto dto) => _sha1(<String>[
    dto.name,
    '${dto.pokedexNumber}',
    '${dto.height}',
    '${dto.weight}',
    dto.types.map((PokeType t) => t.name).join(','),
    '${dto.stats.total}',
    '${dto.generationId}',
  ]);

  static String contentHash(PokemonData row) => _sha1(<String>[
    row.name,
    '${row.pokedexNumber}',
    '${row.height}',
    '${row.weight}',
    namesOfTypes(row.typesJson),
    '${row.totalStats}',
    '${row.generationId}',
  ]);

  static String namesOfTypes(Object? raw) {
    if (raw is! String || raw.isEmpty) return '';
    try {
      final dynamic decoded = jsonDecode(raw);
      if (decoded is! List) return '';
      return decoded
          .map((dynamic e) => '${(e as Map<String, dynamic>)['name']}')
          .join(',');
    } on FormatException {
      return '';
    }
  }

  static String _sha1(List<String> parts) =>
      sha1.convert(utf8.encode(parts.join('|'))).toString();

  String contentHashOf(PokemonDto dto) => PokemonLocalDataSource.hashOfDto(dto);

  // ------------------------------ Escrituras ------------------------------

  /// Añade o actualiza una página del catálogo.
  Future<void> upsertSummaries(
    List<PokemonDto> items, {
    bool notify = true,
  }) async {
    if (items.isEmpty) return;

    await _db.batch((Batch batch) {
      for (final PokemonDto dto in items) {
        final PokemonCompanion summary = PokemonCompanion(
          id: Value<int>(dto.id),
          name: Value<String>(dto.name),
          displayNameEs: Value<String?>(dto.nameEs),
          displayNameEn: Value<String?>(dto.nameEn),
          speciesId: Value<int>(dto.speciesId),
          pokedexNumber: Value<int>(dto.pokedexNumber),
          generationId: Value<int?>(dto.generationId),
          generationName: Value<String?>(dto.generationName),
          isDefault: Value<int>(dto.isDefault ? 1 : 0),
          isLegendary: Value<int>(dto.isLegendary ? 1 : 0),
          isMythical: Value<int>(dto.isMythical ? 1 : 0),
          height: Value<int?>(dto.height),
          weight: Value<int?>(dto.weight),
          baseExperience: Value<int?>(dto.baseExperience),
          totalStats: Value<int>(dto.stats.total),
          typesJson: Value<String>(
            jsonEncode(
              dto.types
                  .map(
                    (PokeType t) => <String, Object?>{
                      'id': t.id,
                      'name': t.name,
                    },
                  )
                  .toList(),
            ),
          ),
          statsJson: Value<String?>(jsonEncode(dto.stats.toJson())),
          contentHash: Value<String?>(hashOfDto(dto)),
          updatedAt: Value<int>(DateTime.now().millisecondsSinceEpoch),
        );

        batch.insert(
          _db.pokemon,
          summary,
          onConflict: DoUpdate<$PokemonTable, PokemonData>(
            ($PokemonTable old) => summary,
          ),
        );

        for (final PokeType type in dto.types) {
          final TypeData typeData = TypeData(id: type.id, name: type.name);
          batch.insert(
            _db.typeTable,
            typeData,
            onConflict: DoUpdate<$TypeTableTable, TypeData>(
              ($TypeTableTable old) => typeData,
            ),
          );
        }

        batch.deleteWhere(
          _db.pokemonType,
          (PokemonType t) => t.pokemonId.equals(dto.id),
        );
        for (int i = 0; i < dto.types.length; i++) {
          batch.insert(
            _db.pokemonType,
            PokemonTypeData(
              pokemonId: dto.id,
              typeId: dto.types[i].id,
              slot: i + 1,
            ),
          );
        }

        batch.deleteWhere(
          _db.pokemonStat,
          (PokemonStat t) => t.pokemonId.equals(dto.id),
        );
        for (final String key in PokemonStats.order) {
          batch.insert(
            _db.pokemonStat,
            PokemonStatData(
              pokemonId: dto.id,
              stat: key,
              baseStat: dto.stats.value(key),
            ),
          );
        }
      }
    });

    if (notify) _db.notifyChanged();
  }

  Future<void> saveSyncState({
    required String resource,
    required DateTime lastSyncedAt,
    required String status,
    String? nextPage,
    String? message,
  }) async {
    await _db
        .into(_db.syncState)
        .insertOnConflictUpdate(
          SyncStateCompanion(
            resource: Value<String>(resource),
            lastSyncedAt: Value<int?>(lastSyncedAt.millisecondsSinceEpoch),
            status: Value<String?>(status),
            nextPage: Value<String?>(nextPage),
            message: Value<String?>(message),
          ),
        );
    _db.notifyChanged();
  }

  /// Elimina el catalogo local completo (Pokemon, tipos, favoritos y estado de sync).
  Future<void> clearCatalog() async {
    await _db.transaction(() async {
      await _db.delete(_db.pokemonType).go();
      await _db.delete(_db.favorite).go();
      await _db.delete(_db.pokemon).go();
      await _db.delete(_db.typeTable).go();
      await _db.delete(_db.syncState).go();
    });
    _db.notifyChanged();
  }
}
