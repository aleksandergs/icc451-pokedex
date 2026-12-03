// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $PokemonTable extends Pokemon with TableInfo<$PokemonTable, PokemonData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PokemonTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _speciesIdMeta = const VerificationMeta(
    'speciesId',
  );
  @override
  late final GeneratedColumn<int> speciesId = GeneratedColumn<int>(
    'species_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pokedexNumberMeta = const VerificationMeta(
    'pokedexNumber',
  );
  @override
  late final GeneratedColumn<int> pokedexNumber = GeneratedColumn<int>(
    'pokedex_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _generationIdMeta = const VerificationMeta(
    'generationId',
  );
  @override
  late final GeneratedColumn<int> generationId = GeneratedColumn<int>(
    'generation_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _generationNameMeta = const VerificationMeta(
    'generationName',
  );
  @override
  late final GeneratedColumn<String> generationName = GeneratedColumn<String>(
    'generation_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameEsMeta = const VerificationMeta(
    'displayNameEs',
  );
  @override
  late final GeneratedColumn<String> displayNameEs = GeneratedColumn<String>(
    'display_name_es',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _displayNameEnMeta = const VerificationMeta(
    'displayNameEn',
  );
  @override
  late final GeneratedColumn<String> displayNameEn = GeneratedColumn<String>(
    'display_name_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<int> isDefault = GeneratedColumn<int>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isLegendaryMeta = const VerificationMeta(
    'isLegendary',
  );
  @override
  late final GeneratedColumn<int> isLegendary = GeneratedColumn<int>(
    'is_legendary',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isMythicalMeta = const VerificationMeta(
    'isMythical',
  );
  @override
  late final GeneratedColumn<int> isMythical = GeneratedColumn<int>(
    'is_mythical',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
    'height',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<int> weight = GeneratedColumn<int>(
    'weight',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _baseExperienceMeta = const VerificationMeta(
    'baseExperience',
  );
  @override
  late final GeneratedColumn<int> baseExperience = GeneratedColumn<int>(
    'base_experience',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalStatsMeta = const VerificationMeta(
    'totalStats',
  );
  @override
  late final GeneratedColumn<int> totalStats = GeneratedColumn<int>(
    'total_stats',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _typesJsonMeta = const VerificationMeta(
    'typesJson',
  );
  @override
  late final GeneratedColumn<String> typesJson = GeneratedColumn<String>(
    'types_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _statsJsonMeta = const VerificationMeta(
    'statsJson',
  );
  @override
  late final GeneratedColumn<String> statsJson = GeneratedColumn<String>(
    'stats_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _abilitiesJsonMeta = const VerificationMeta(
    'abilitiesJson',
  );
  @override
  late final GeneratedColumn<String> abilitiesJson = GeneratedColumn<String>(
    'abilities_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _movesJsonMeta = const VerificationMeta(
    'movesJson',
  );
  @override
  late final GeneratedColumn<String> movesJson = GeneratedColumn<String>(
    'moves_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _evolutionJsonMeta = const VerificationMeta(
    'evolutionJson',
  );
  @override
  late final GeneratedColumn<String> evolutionJson = GeneratedColumn<String>(
    'evolution_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _variantsJsonMeta = const VerificationMeta(
    'variantsJson',
  );
  @override
  late final GeneratedColumn<String> variantsJson = GeneratedColumn<String>(
    'variants_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eggGroupsJsonMeta = const VerificationMeta(
    'eggGroupsJson',
  );
  @override
  late final GeneratedColumn<String> eggGroupsJson = GeneratedColumn<String>(
    'egg_groups_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genusEsMeta = const VerificationMeta(
    'genusEs',
  );
  @override
  late final GeneratedColumn<String> genusEs = GeneratedColumn<String>(
    'genus_es',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genusEnMeta = const VerificationMeta(
    'genusEn',
  );
  @override
  late final GeneratedColumn<String> genusEn = GeneratedColumn<String>(
    'genus_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _flavorTextEsMeta = const VerificationMeta(
    'flavorTextEs',
  );
  @override
  late final GeneratedColumn<String> flavorTextEs = GeneratedColumn<String>(
    'flavor_text_es',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _flavorTextEnMeta = const VerificationMeta(
    'flavorTextEn',
  );
  @override
  late final GeneratedColumn<String> flavorTextEn = GeneratedColumn<String>(
    'flavor_text_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _habitatMeta = const VerificationMeta(
    'habitat',
  );
  @override
  late final GeneratedColumn<String> habitat = GeneratedColumn<String>(
    'habitat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionGroupMeta = const VerificationMeta(
    'versionGroup',
  );
  @override
  late final GeneratedColumn<String> versionGroup = GeneratedColumn<String>(
    'version_group',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _detailSyncedMeta = const VerificationMeta(
    'detailSynced',
  );
  @override
  late final GeneratedColumn<int> detailSynced = GeneratedColumn<int>(
    'detail_synced',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _contentHashMeta = const VerificationMeta(
    'contentHash',
  );
  @override
  late final GeneratedColumn<String> contentHash = GeneratedColumn<String>(
    'content_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    speciesId,
    pokedexNumber,
    generationId,
    generationName,
    updatedAt,
    displayNameEs,
    displayNameEn,
    isDefault,
    isLegendary,
    isMythical,
    height,
    weight,
    baseExperience,
    totalStats,
    typesJson,
    statsJson,
    abilitiesJson,
    movesJson,
    evolutionJson,
    variantsJson,
    eggGroupsJson,
    genusEs,
    genusEn,
    flavorTextEs,
    flavorTextEn,
    habitat,
    versionGroup,
    detailSynced,
    contentHash,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pokemon';
  @override
  VerificationContext validateIntegrity(
    Insertable<PokemonData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('species_id')) {
      context.handle(
        _speciesIdMeta,
        speciesId.isAcceptableOrUnknown(data['species_id']!, _speciesIdMeta),
      );
    } else if (isInserting) {
      context.missing(_speciesIdMeta);
    }
    if (data.containsKey('pokedex_number')) {
      context.handle(
        _pokedexNumberMeta,
        pokedexNumber.isAcceptableOrUnknown(
          data['pokedex_number']!,
          _pokedexNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pokedexNumberMeta);
    }
    if (data.containsKey('generation_id')) {
      context.handle(
        _generationIdMeta,
        generationId.isAcceptableOrUnknown(
          data['generation_id']!,
          _generationIdMeta,
        ),
      );
    }
    if (data.containsKey('generation_name')) {
      context.handle(
        _generationNameMeta,
        generationName.isAcceptableOrUnknown(
          data['generation_name']!,
          _generationNameMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('display_name_es')) {
      context.handle(
        _displayNameEsMeta,
        displayNameEs.isAcceptableOrUnknown(
          data['display_name_es']!,
          _displayNameEsMeta,
        ),
      );
    }
    if (data.containsKey('display_name_en')) {
      context.handle(
        _displayNameEnMeta,
        displayNameEn.isAcceptableOrUnknown(
          data['display_name_en']!,
          _displayNameEnMeta,
        ),
      );
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('is_legendary')) {
      context.handle(
        _isLegendaryMeta,
        isLegendary.isAcceptableOrUnknown(
          data['is_legendary']!,
          _isLegendaryMeta,
        ),
      );
    }
    if (data.containsKey('is_mythical')) {
      context.handle(
        _isMythicalMeta,
        isMythical.isAcceptableOrUnknown(data['is_mythical']!, _isMythicalMeta),
      );
    }
    if (data.containsKey('height')) {
      context.handle(
        _heightMeta,
        height.isAcceptableOrUnknown(data['height']!, _heightMeta),
      );
    }
    if (data.containsKey('weight')) {
      context.handle(
        _weightMeta,
        weight.isAcceptableOrUnknown(data['weight']!, _weightMeta),
      );
    }
    if (data.containsKey('base_experience')) {
      context.handle(
        _baseExperienceMeta,
        baseExperience.isAcceptableOrUnknown(
          data['base_experience']!,
          _baseExperienceMeta,
        ),
      );
    }
    if (data.containsKey('total_stats')) {
      context.handle(
        _totalStatsMeta,
        totalStats.isAcceptableOrUnknown(data['total_stats']!, _totalStatsMeta),
      );
    }
    if (data.containsKey('types_json')) {
      context.handle(
        _typesJsonMeta,
        typesJson.isAcceptableOrUnknown(data['types_json']!, _typesJsonMeta),
      );
    }
    if (data.containsKey('stats_json')) {
      context.handle(
        _statsJsonMeta,
        statsJson.isAcceptableOrUnknown(data['stats_json']!, _statsJsonMeta),
      );
    }
    if (data.containsKey('abilities_json')) {
      context.handle(
        _abilitiesJsonMeta,
        abilitiesJson.isAcceptableOrUnknown(
          data['abilities_json']!,
          _abilitiesJsonMeta,
        ),
      );
    }
    if (data.containsKey('moves_json')) {
      context.handle(
        _movesJsonMeta,
        movesJson.isAcceptableOrUnknown(data['moves_json']!, _movesJsonMeta),
      );
    }
    if (data.containsKey('evolution_json')) {
      context.handle(
        _evolutionJsonMeta,
        evolutionJson.isAcceptableOrUnknown(
          data['evolution_json']!,
          _evolutionJsonMeta,
        ),
      );
    }
    if (data.containsKey('variants_json')) {
      context.handle(
        _variantsJsonMeta,
        variantsJson.isAcceptableOrUnknown(
          data['variants_json']!,
          _variantsJsonMeta,
        ),
      );
    }
    if (data.containsKey('egg_groups_json')) {
      context.handle(
        _eggGroupsJsonMeta,
        eggGroupsJson.isAcceptableOrUnknown(
          data['egg_groups_json']!,
          _eggGroupsJsonMeta,
        ),
      );
    }
    if (data.containsKey('genus_es')) {
      context.handle(
        _genusEsMeta,
        genusEs.isAcceptableOrUnknown(data['genus_es']!, _genusEsMeta),
      );
    }
    if (data.containsKey('genus_en')) {
      context.handle(
        _genusEnMeta,
        genusEn.isAcceptableOrUnknown(data['genus_en']!, _genusEnMeta),
      );
    }
    if (data.containsKey('flavor_text_es')) {
      context.handle(
        _flavorTextEsMeta,
        flavorTextEs.isAcceptableOrUnknown(
          data['flavor_text_es']!,
          _flavorTextEsMeta,
        ),
      );
    }
    if (data.containsKey('flavor_text_en')) {
      context.handle(
        _flavorTextEnMeta,
        flavorTextEn.isAcceptableOrUnknown(
          data['flavor_text_en']!,
          _flavorTextEnMeta,
        ),
      );
    }
    if (data.containsKey('habitat')) {
      context.handle(
        _habitatMeta,
        habitat.isAcceptableOrUnknown(data['habitat']!, _habitatMeta),
      );
    }
    if (data.containsKey('version_group')) {
      context.handle(
        _versionGroupMeta,
        versionGroup.isAcceptableOrUnknown(
          data['version_group']!,
          _versionGroupMeta,
        ),
      );
    }
    if (data.containsKey('detail_synced')) {
      context.handle(
        _detailSyncedMeta,
        detailSynced.isAcceptableOrUnknown(
          data['detail_synced']!,
          _detailSyncedMeta,
        ),
      );
    }
    if (data.containsKey('content_hash')) {
      context.handle(
        _contentHashMeta,
        contentHash.isAcceptableOrUnknown(
          data['content_hash']!,
          _contentHashMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PokemonData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PokemonData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      speciesId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}species_id'],
      )!,
      pokedexNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pokedex_number'],
      )!,
      generationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}generation_id'],
      ),
      generationName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}generation_name'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      displayNameEs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name_es'],
      ),
      displayNameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name_en'],
      ),
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_default'],
      )!,
      isLegendary: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_legendary'],
      )!,
      isMythical: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_mythical'],
      )!,
      height: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height'],
      ),
      weight: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weight'],
      ),
      baseExperience: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_experience'],
      ),
      totalStats: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_stats'],
      )!,
      typesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}types_json'],
      )!,
      statsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stats_json'],
      ),
      abilitiesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}abilities_json'],
      ),
      movesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moves_json'],
      ),
      evolutionJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evolution_json'],
      ),
      variantsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}variants_json'],
      ),
      eggGroupsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}egg_groups_json'],
      ),
      genusEs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genus_es'],
      ),
      genusEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genus_en'],
      ),
      flavorTextEs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flavor_text_es'],
      ),
      flavorTextEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flavor_text_en'],
      ),
      habitat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}habitat'],
      ),
      versionGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version_group'],
      ),
      detailSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}detail_synced'],
      )!,
      contentHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_hash'],
      ),
    );
  }

  @override
  $PokemonTable createAlias(String alias) {
    return $PokemonTable(attachedDatabase, alias);
  }
}

class PokemonData extends DataClass implements Insertable<PokemonData> {
  final int id;
  final String name;
  final int speciesId;
  final int pokedexNumber;
  final int? generationId;
  final String? generationName;
  final int updatedAt;

  /// Detalles extra
  final String? displayNameEs;
  final String? displayNameEn;
  final int isDefault;
  final int isLegendary;
  final int isMythical;
  final int? height;
  final int? weight;
  final int? baseExperience;
  final int totalStats;
  final String typesJson;
  final String? statsJson;
  final String? abilitiesJson;
  final String? movesJson;
  final String? evolutionJson;
  final String? variantsJson;
  final String? eggGroupsJson;
  final String? genusEs;
  final String? genusEn;
  final String? flavorTextEs;
  final String? flavorTextEn;
  final String? habitat;
  final String? versionGroup;
  final int detailSynced;
  final String? contentHash;
  const PokemonData({
    required this.id,
    required this.name,
    required this.speciesId,
    required this.pokedexNumber,
    this.generationId,
    this.generationName,
    required this.updatedAt,
    this.displayNameEs,
    this.displayNameEn,
    required this.isDefault,
    required this.isLegendary,
    required this.isMythical,
    this.height,
    this.weight,
    this.baseExperience,
    required this.totalStats,
    required this.typesJson,
    this.statsJson,
    this.abilitiesJson,
    this.movesJson,
    this.evolutionJson,
    this.variantsJson,
    this.eggGroupsJson,
    this.genusEs,
    this.genusEn,
    this.flavorTextEs,
    this.flavorTextEn,
    this.habitat,
    this.versionGroup,
    required this.detailSynced,
    this.contentHash,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['species_id'] = Variable<int>(speciesId);
    map['pokedex_number'] = Variable<int>(pokedexNumber);
    if (!nullToAbsent || generationId != null) {
      map['generation_id'] = Variable<int>(generationId);
    }
    if (!nullToAbsent || generationName != null) {
      map['generation_name'] = Variable<String>(generationName);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    if (!nullToAbsent || displayNameEs != null) {
      map['display_name_es'] = Variable<String>(displayNameEs);
    }
    if (!nullToAbsent || displayNameEn != null) {
      map['display_name_en'] = Variable<String>(displayNameEn);
    }
    map['is_default'] = Variable<int>(isDefault);
    map['is_legendary'] = Variable<int>(isLegendary);
    map['is_mythical'] = Variable<int>(isMythical);
    if (!nullToAbsent || height != null) {
      map['height'] = Variable<int>(height);
    }
    if (!nullToAbsent || weight != null) {
      map['weight'] = Variable<int>(weight);
    }
    if (!nullToAbsent || baseExperience != null) {
      map['base_experience'] = Variable<int>(baseExperience);
    }
    map['total_stats'] = Variable<int>(totalStats);
    map['types_json'] = Variable<String>(typesJson);
    if (!nullToAbsent || statsJson != null) {
      map['stats_json'] = Variable<String>(statsJson);
    }
    if (!nullToAbsent || abilitiesJson != null) {
      map['abilities_json'] = Variable<String>(abilitiesJson);
    }
    if (!nullToAbsent || movesJson != null) {
      map['moves_json'] = Variable<String>(movesJson);
    }
    if (!nullToAbsent || evolutionJson != null) {
      map['evolution_json'] = Variable<String>(evolutionJson);
    }
    if (!nullToAbsent || variantsJson != null) {
      map['variants_json'] = Variable<String>(variantsJson);
    }
    if (!nullToAbsent || eggGroupsJson != null) {
      map['egg_groups_json'] = Variable<String>(eggGroupsJson);
    }
    if (!nullToAbsent || genusEs != null) {
      map['genus_es'] = Variable<String>(genusEs);
    }
    if (!nullToAbsent || genusEn != null) {
      map['genus_en'] = Variable<String>(genusEn);
    }
    if (!nullToAbsent || flavorTextEs != null) {
      map['flavor_text_es'] = Variable<String>(flavorTextEs);
    }
    if (!nullToAbsent || flavorTextEn != null) {
      map['flavor_text_en'] = Variable<String>(flavorTextEn);
    }
    if (!nullToAbsent || habitat != null) {
      map['habitat'] = Variable<String>(habitat);
    }
    if (!nullToAbsent || versionGroup != null) {
      map['version_group'] = Variable<String>(versionGroup);
    }
    map['detail_synced'] = Variable<int>(detailSynced);
    if (!nullToAbsent || contentHash != null) {
      map['content_hash'] = Variable<String>(contentHash);
    }
    return map;
  }

  PokemonCompanion toCompanion(bool nullToAbsent) {
    return PokemonCompanion(
      id: Value(id),
      name: Value(name),
      speciesId: Value(speciesId),
      pokedexNumber: Value(pokedexNumber),
      generationId: generationId == null && nullToAbsent
          ? const Value.absent()
          : Value(generationId),
      generationName: generationName == null && nullToAbsent
          ? const Value.absent()
          : Value(generationName),
      updatedAt: Value(updatedAt),
      displayNameEs: displayNameEs == null && nullToAbsent
          ? const Value.absent()
          : Value(displayNameEs),
      displayNameEn: displayNameEn == null && nullToAbsent
          ? const Value.absent()
          : Value(displayNameEn),
      isDefault: Value(isDefault),
      isLegendary: Value(isLegendary),
      isMythical: Value(isMythical),
      height: height == null && nullToAbsent
          ? const Value.absent()
          : Value(height),
      weight: weight == null && nullToAbsent
          ? const Value.absent()
          : Value(weight),
      baseExperience: baseExperience == null && nullToAbsent
          ? const Value.absent()
          : Value(baseExperience),
      totalStats: Value(totalStats),
      typesJson: Value(typesJson),
      statsJson: statsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(statsJson),
      abilitiesJson: abilitiesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(abilitiesJson),
      movesJson: movesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(movesJson),
      evolutionJson: evolutionJson == null && nullToAbsent
          ? const Value.absent()
          : Value(evolutionJson),
      variantsJson: variantsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(variantsJson),
      eggGroupsJson: eggGroupsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(eggGroupsJson),
      genusEs: genusEs == null && nullToAbsent
          ? const Value.absent()
          : Value(genusEs),
      genusEn: genusEn == null && nullToAbsent
          ? const Value.absent()
          : Value(genusEn),
      flavorTextEs: flavorTextEs == null && nullToAbsent
          ? const Value.absent()
          : Value(flavorTextEs),
      flavorTextEn: flavorTextEn == null && nullToAbsent
          ? const Value.absent()
          : Value(flavorTextEn),
      habitat: habitat == null && nullToAbsent
          ? const Value.absent()
          : Value(habitat),
      versionGroup: versionGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(versionGroup),
      detailSynced: Value(detailSynced),
      contentHash: contentHash == null && nullToAbsent
          ? const Value.absent()
          : Value(contentHash),
    );
  }

  factory PokemonData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PokemonData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      speciesId: serializer.fromJson<int>(json['speciesId']),
      pokedexNumber: serializer.fromJson<int>(json['pokedexNumber']),
      generationId: serializer.fromJson<int?>(json['generationId']),
      generationName: serializer.fromJson<String?>(json['generationName']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      displayNameEs: serializer.fromJson<String?>(json['displayNameEs']),
      displayNameEn: serializer.fromJson<String?>(json['displayNameEn']),
      isDefault: serializer.fromJson<int>(json['isDefault']),
      isLegendary: serializer.fromJson<int>(json['isLegendary']),
      isMythical: serializer.fromJson<int>(json['isMythical']),
      height: serializer.fromJson<int?>(json['height']),
      weight: serializer.fromJson<int?>(json['weight']),
      baseExperience: serializer.fromJson<int?>(json['baseExperience']),
      totalStats: serializer.fromJson<int>(json['totalStats']),
      typesJson: serializer.fromJson<String>(json['typesJson']),
      statsJson: serializer.fromJson<String?>(json['statsJson']),
      abilitiesJson: serializer.fromJson<String?>(json['abilitiesJson']),
      movesJson: serializer.fromJson<String?>(json['movesJson']),
      evolutionJson: serializer.fromJson<String?>(json['evolutionJson']),
      variantsJson: serializer.fromJson<String?>(json['variantsJson']),
      eggGroupsJson: serializer.fromJson<String?>(json['eggGroupsJson']),
      genusEs: serializer.fromJson<String?>(json['genusEs']),
      genusEn: serializer.fromJson<String?>(json['genusEn']),
      flavorTextEs: serializer.fromJson<String?>(json['flavorTextEs']),
      flavorTextEn: serializer.fromJson<String?>(json['flavorTextEn']),
      habitat: serializer.fromJson<String?>(json['habitat']),
      versionGroup: serializer.fromJson<String?>(json['versionGroup']),
      detailSynced: serializer.fromJson<int>(json['detailSynced']),
      contentHash: serializer.fromJson<String?>(json['contentHash']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'speciesId': serializer.toJson<int>(speciesId),
      'pokedexNumber': serializer.toJson<int>(pokedexNumber),
      'generationId': serializer.toJson<int?>(generationId),
      'generationName': serializer.toJson<String?>(generationName),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'displayNameEs': serializer.toJson<String?>(displayNameEs),
      'displayNameEn': serializer.toJson<String?>(displayNameEn),
      'isDefault': serializer.toJson<int>(isDefault),
      'isLegendary': serializer.toJson<int>(isLegendary),
      'isMythical': serializer.toJson<int>(isMythical),
      'height': serializer.toJson<int?>(height),
      'weight': serializer.toJson<int?>(weight),
      'baseExperience': serializer.toJson<int?>(baseExperience),
      'totalStats': serializer.toJson<int>(totalStats),
      'typesJson': serializer.toJson<String>(typesJson),
      'statsJson': serializer.toJson<String?>(statsJson),
      'abilitiesJson': serializer.toJson<String?>(abilitiesJson),
      'movesJson': serializer.toJson<String?>(movesJson),
      'evolutionJson': serializer.toJson<String?>(evolutionJson),
      'variantsJson': serializer.toJson<String?>(variantsJson),
      'eggGroupsJson': serializer.toJson<String?>(eggGroupsJson),
      'genusEs': serializer.toJson<String?>(genusEs),
      'genusEn': serializer.toJson<String?>(genusEn),
      'flavorTextEs': serializer.toJson<String?>(flavorTextEs),
      'flavorTextEn': serializer.toJson<String?>(flavorTextEn),
      'habitat': serializer.toJson<String?>(habitat),
      'versionGroup': serializer.toJson<String?>(versionGroup),
      'detailSynced': serializer.toJson<int>(detailSynced),
      'contentHash': serializer.toJson<String?>(contentHash),
    };
  }

  PokemonData copyWith({
    int? id,
    String? name,
    int? speciesId,
    int? pokedexNumber,
    Value<int?> generationId = const Value.absent(),
    Value<String?> generationName = const Value.absent(),
    int? updatedAt,
    Value<String?> displayNameEs = const Value.absent(),
    Value<String?> displayNameEn = const Value.absent(),
    int? isDefault,
    int? isLegendary,
    int? isMythical,
    Value<int?> height = const Value.absent(),
    Value<int?> weight = const Value.absent(),
    Value<int?> baseExperience = const Value.absent(),
    int? totalStats,
    String? typesJson,
    Value<String?> statsJson = const Value.absent(),
    Value<String?> abilitiesJson = const Value.absent(),
    Value<String?> movesJson = const Value.absent(),
    Value<String?> evolutionJson = const Value.absent(),
    Value<String?> variantsJson = const Value.absent(),
    Value<String?> eggGroupsJson = const Value.absent(),
    Value<String?> genusEs = const Value.absent(),
    Value<String?> genusEn = const Value.absent(),
    Value<String?> flavorTextEs = const Value.absent(),
    Value<String?> flavorTextEn = const Value.absent(),
    Value<String?> habitat = const Value.absent(),
    Value<String?> versionGroup = const Value.absent(),
    int? detailSynced,
    Value<String?> contentHash = const Value.absent(),
  }) => PokemonData(
    id: id ?? this.id,
    name: name ?? this.name,
    speciesId: speciesId ?? this.speciesId,
    pokedexNumber: pokedexNumber ?? this.pokedexNumber,
    generationId: generationId.present ? generationId.value : this.generationId,
    generationName: generationName.present
        ? generationName.value
        : this.generationName,
    updatedAt: updatedAt ?? this.updatedAt,
    displayNameEs: displayNameEs.present
        ? displayNameEs.value
        : this.displayNameEs,
    displayNameEn: displayNameEn.present
        ? displayNameEn.value
        : this.displayNameEn,
    isDefault: isDefault ?? this.isDefault,
    isLegendary: isLegendary ?? this.isLegendary,
    isMythical: isMythical ?? this.isMythical,
    height: height.present ? height.value : this.height,
    weight: weight.present ? weight.value : this.weight,
    baseExperience: baseExperience.present
        ? baseExperience.value
        : this.baseExperience,
    totalStats: totalStats ?? this.totalStats,
    typesJson: typesJson ?? this.typesJson,
    statsJson: statsJson.present ? statsJson.value : this.statsJson,
    abilitiesJson: abilitiesJson.present
        ? abilitiesJson.value
        : this.abilitiesJson,
    movesJson: movesJson.present ? movesJson.value : this.movesJson,
    evolutionJson: evolutionJson.present
        ? evolutionJson.value
        : this.evolutionJson,
    variantsJson: variantsJson.present ? variantsJson.value : this.variantsJson,
    eggGroupsJson: eggGroupsJson.present
        ? eggGroupsJson.value
        : this.eggGroupsJson,
    genusEs: genusEs.present ? genusEs.value : this.genusEs,
    genusEn: genusEn.present ? genusEn.value : this.genusEn,
    flavorTextEs: flavorTextEs.present ? flavorTextEs.value : this.flavorTextEs,
    flavorTextEn: flavorTextEn.present ? flavorTextEn.value : this.flavorTextEn,
    habitat: habitat.present ? habitat.value : this.habitat,
    versionGroup: versionGroup.present ? versionGroup.value : this.versionGroup,
    detailSynced: detailSynced ?? this.detailSynced,
    contentHash: contentHash.present ? contentHash.value : this.contentHash,
  );
  PokemonData copyWithCompanion(PokemonCompanion data) {
    return PokemonData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      speciesId: data.speciesId.present ? data.speciesId.value : this.speciesId,
      pokedexNumber: data.pokedexNumber.present
          ? data.pokedexNumber.value
          : this.pokedexNumber,
      generationId: data.generationId.present
          ? data.generationId.value
          : this.generationId,
      generationName: data.generationName.present
          ? data.generationName.value
          : this.generationName,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      displayNameEs: data.displayNameEs.present
          ? data.displayNameEs.value
          : this.displayNameEs,
      displayNameEn: data.displayNameEn.present
          ? data.displayNameEn.value
          : this.displayNameEn,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      isLegendary: data.isLegendary.present
          ? data.isLegendary.value
          : this.isLegendary,
      isMythical: data.isMythical.present
          ? data.isMythical.value
          : this.isMythical,
      height: data.height.present ? data.height.value : this.height,
      weight: data.weight.present ? data.weight.value : this.weight,
      baseExperience: data.baseExperience.present
          ? data.baseExperience.value
          : this.baseExperience,
      totalStats: data.totalStats.present
          ? data.totalStats.value
          : this.totalStats,
      typesJson: data.typesJson.present ? data.typesJson.value : this.typesJson,
      statsJson: data.statsJson.present ? data.statsJson.value : this.statsJson,
      abilitiesJson: data.abilitiesJson.present
          ? data.abilitiesJson.value
          : this.abilitiesJson,
      movesJson: data.movesJson.present ? data.movesJson.value : this.movesJson,
      evolutionJson: data.evolutionJson.present
          ? data.evolutionJson.value
          : this.evolutionJson,
      variantsJson: data.variantsJson.present
          ? data.variantsJson.value
          : this.variantsJson,
      eggGroupsJson: data.eggGroupsJson.present
          ? data.eggGroupsJson.value
          : this.eggGroupsJson,
      genusEs: data.genusEs.present ? data.genusEs.value : this.genusEs,
      genusEn: data.genusEn.present ? data.genusEn.value : this.genusEn,
      flavorTextEs: data.flavorTextEs.present
          ? data.flavorTextEs.value
          : this.flavorTextEs,
      flavorTextEn: data.flavorTextEn.present
          ? data.flavorTextEn.value
          : this.flavorTextEn,
      habitat: data.habitat.present ? data.habitat.value : this.habitat,
      versionGroup: data.versionGroup.present
          ? data.versionGroup.value
          : this.versionGroup,
      detailSynced: data.detailSynced.present
          ? data.detailSynced.value
          : this.detailSynced,
      contentHash: data.contentHash.present
          ? data.contentHash.value
          : this.contentHash,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PokemonData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('speciesId: $speciesId, ')
          ..write('pokedexNumber: $pokedexNumber, ')
          ..write('generationId: $generationId, ')
          ..write('generationName: $generationName, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('displayNameEs: $displayNameEs, ')
          ..write('displayNameEn: $displayNameEn, ')
          ..write('isDefault: $isDefault, ')
          ..write('isLegendary: $isLegendary, ')
          ..write('isMythical: $isMythical, ')
          ..write('height: $height, ')
          ..write('weight: $weight, ')
          ..write('baseExperience: $baseExperience, ')
          ..write('totalStats: $totalStats, ')
          ..write('typesJson: $typesJson, ')
          ..write('statsJson: $statsJson, ')
          ..write('abilitiesJson: $abilitiesJson, ')
          ..write('movesJson: $movesJson, ')
          ..write('evolutionJson: $evolutionJson, ')
          ..write('variantsJson: $variantsJson, ')
          ..write('eggGroupsJson: $eggGroupsJson, ')
          ..write('genusEs: $genusEs, ')
          ..write('genusEn: $genusEn, ')
          ..write('flavorTextEs: $flavorTextEs, ')
          ..write('flavorTextEn: $flavorTextEn, ')
          ..write('habitat: $habitat, ')
          ..write('versionGroup: $versionGroup, ')
          ..write('detailSynced: $detailSynced, ')
          ..write('contentHash: $contentHash')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    speciesId,
    pokedexNumber,
    generationId,
    generationName,
    updatedAt,
    displayNameEs,
    displayNameEn,
    isDefault,
    isLegendary,
    isMythical,
    height,
    weight,
    baseExperience,
    totalStats,
    typesJson,
    statsJson,
    abilitiesJson,
    movesJson,
    evolutionJson,
    variantsJson,
    eggGroupsJson,
    genusEs,
    genusEn,
    flavorTextEs,
    flavorTextEn,
    habitat,
    versionGroup,
    detailSynced,
    contentHash,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PokemonData &&
          other.id == this.id &&
          other.name == this.name &&
          other.speciesId == this.speciesId &&
          other.pokedexNumber == this.pokedexNumber &&
          other.generationId == this.generationId &&
          other.generationName == this.generationName &&
          other.updatedAt == this.updatedAt &&
          other.displayNameEs == this.displayNameEs &&
          other.displayNameEn == this.displayNameEn &&
          other.isDefault == this.isDefault &&
          other.isLegendary == this.isLegendary &&
          other.isMythical == this.isMythical &&
          other.height == this.height &&
          other.weight == this.weight &&
          other.baseExperience == this.baseExperience &&
          other.totalStats == this.totalStats &&
          other.typesJson == this.typesJson &&
          other.statsJson == this.statsJson &&
          other.abilitiesJson == this.abilitiesJson &&
          other.movesJson == this.movesJson &&
          other.evolutionJson == this.evolutionJson &&
          other.variantsJson == this.variantsJson &&
          other.eggGroupsJson == this.eggGroupsJson &&
          other.genusEs == this.genusEs &&
          other.genusEn == this.genusEn &&
          other.flavorTextEs == this.flavorTextEs &&
          other.flavorTextEn == this.flavorTextEn &&
          other.habitat == this.habitat &&
          other.versionGroup == this.versionGroup &&
          other.detailSynced == this.detailSynced &&
          other.contentHash == this.contentHash);
}

class PokemonCompanion extends UpdateCompanion<PokemonData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> speciesId;
  final Value<int> pokedexNumber;
  final Value<int?> generationId;
  final Value<String?> generationName;
  final Value<int> updatedAt;
  final Value<String?> displayNameEs;
  final Value<String?> displayNameEn;
  final Value<int> isDefault;
  final Value<int> isLegendary;
  final Value<int> isMythical;
  final Value<int?> height;
  final Value<int?> weight;
  final Value<int?> baseExperience;
  final Value<int> totalStats;
  final Value<String> typesJson;
  final Value<String?> statsJson;
  final Value<String?> abilitiesJson;
  final Value<String?> movesJson;
  final Value<String?> evolutionJson;
  final Value<String?> variantsJson;
  final Value<String?> eggGroupsJson;
  final Value<String?> genusEs;
  final Value<String?> genusEn;
  final Value<String?> flavorTextEs;
  final Value<String?> flavorTextEn;
  final Value<String?> habitat;
  final Value<String?> versionGroup;
  final Value<int> detailSynced;
  final Value<String?> contentHash;
  const PokemonCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.pokedexNumber = const Value.absent(),
    this.generationId = const Value.absent(),
    this.generationName = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.displayNameEs = const Value.absent(),
    this.displayNameEn = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isLegendary = const Value.absent(),
    this.isMythical = const Value.absent(),
    this.height = const Value.absent(),
    this.weight = const Value.absent(),
    this.baseExperience = const Value.absent(),
    this.totalStats = const Value.absent(),
    this.typesJson = const Value.absent(),
    this.statsJson = const Value.absent(),
    this.abilitiesJson = const Value.absent(),
    this.movesJson = const Value.absent(),
    this.evolutionJson = const Value.absent(),
    this.variantsJson = const Value.absent(),
    this.eggGroupsJson = const Value.absent(),
    this.genusEs = const Value.absent(),
    this.genusEn = const Value.absent(),
    this.flavorTextEs = const Value.absent(),
    this.flavorTextEn = const Value.absent(),
    this.habitat = const Value.absent(),
    this.versionGroup = const Value.absent(),
    this.detailSynced = const Value.absent(),
    this.contentHash = const Value.absent(),
  });
  PokemonCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int speciesId,
    required int pokedexNumber,
    this.generationId = const Value.absent(),
    this.generationName = const Value.absent(),
    required int updatedAt,
    this.displayNameEs = const Value.absent(),
    this.displayNameEn = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.isLegendary = const Value.absent(),
    this.isMythical = const Value.absent(),
    this.height = const Value.absent(),
    this.weight = const Value.absent(),
    this.baseExperience = const Value.absent(),
    this.totalStats = const Value.absent(),
    this.typesJson = const Value.absent(),
    this.statsJson = const Value.absent(),
    this.abilitiesJson = const Value.absent(),
    this.movesJson = const Value.absent(),
    this.evolutionJson = const Value.absent(),
    this.variantsJson = const Value.absent(),
    this.eggGroupsJson = const Value.absent(),
    this.genusEs = const Value.absent(),
    this.genusEn = const Value.absent(),
    this.flavorTextEs = const Value.absent(),
    this.flavorTextEn = const Value.absent(),
    this.habitat = const Value.absent(),
    this.versionGroup = const Value.absent(),
    this.detailSynced = const Value.absent(),
    this.contentHash = const Value.absent(),
  }) : name = Value(name),
       speciesId = Value(speciesId),
       pokedexNumber = Value(pokedexNumber),
       updatedAt = Value(updatedAt);
  static Insertable<PokemonData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? speciesId,
    Expression<int>? pokedexNumber,
    Expression<int>? generationId,
    Expression<String>? generationName,
    Expression<int>? updatedAt,
    Expression<String>? displayNameEs,
    Expression<String>? displayNameEn,
    Expression<int>? isDefault,
    Expression<int>? isLegendary,
    Expression<int>? isMythical,
    Expression<int>? height,
    Expression<int>? weight,
    Expression<int>? baseExperience,
    Expression<int>? totalStats,
    Expression<String>? typesJson,
    Expression<String>? statsJson,
    Expression<String>? abilitiesJson,
    Expression<String>? movesJson,
    Expression<String>? evolutionJson,
    Expression<String>? variantsJson,
    Expression<String>? eggGroupsJson,
    Expression<String>? genusEs,
    Expression<String>? genusEn,
    Expression<String>? flavorTextEs,
    Expression<String>? flavorTextEn,
    Expression<String>? habitat,
    Expression<String>? versionGroup,
    Expression<int>? detailSynced,
    Expression<String>? contentHash,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (speciesId != null) 'species_id': speciesId,
      if (pokedexNumber != null) 'pokedex_number': pokedexNumber,
      if (generationId != null) 'generation_id': generationId,
      if (generationName != null) 'generation_name': generationName,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (displayNameEs != null) 'display_name_es': displayNameEs,
      if (displayNameEn != null) 'display_name_en': displayNameEn,
      if (isDefault != null) 'is_default': isDefault,
      if (isLegendary != null) 'is_legendary': isLegendary,
      if (isMythical != null) 'is_mythical': isMythical,
      if (height != null) 'height': height,
      if (weight != null) 'weight': weight,
      if (baseExperience != null) 'base_experience': baseExperience,
      if (totalStats != null) 'total_stats': totalStats,
      if (typesJson != null) 'types_json': typesJson,
      if (statsJson != null) 'stats_json': statsJson,
      if (abilitiesJson != null) 'abilities_json': abilitiesJson,
      if (movesJson != null) 'moves_json': movesJson,
      if (evolutionJson != null) 'evolution_json': evolutionJson,
      if (variantsJson != null) 'variants_json': variantsJson,
      if (eggGroupsJson != null) 'egg_groups_json': eggGroupsJson,
      if (genusEs != null) 'genus_es': genusEs,
      if (genusEn != null) 'genus_en': genusEn,
      if (flavorTextEs != null) 'flavor_text_es': flavorTextEs,
      if (flavorTextEn != null) 'flavor_text_en': flavorTextEn,
      if (habitat != null) 'habitat': habitat,
      if (versionGroup != null) 'version_group': versionGroup,
      if (detailSynced != null) 'detail_synced': detailSynced,
      if (contentHash != null) 'content_hash': contentHash,
    });
  }

  PokemonCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? speciesId,
    Value<int>? pokedexNumber,
    Value<int?>? generationId,
    Value<String?>? generationName,
    Value<int>? updatedAt,
    Value<String?>? displayNameEs,
    Value<String?>? displayNameEn,
    Value<int>? isDefault,
    Value<int>? isLegendary,
    Value<int>? isMythical,
    Value<int?>? height,
    Value<int?>? weight,
    Value<int?>? baseExperience,
    Value<int>? totalStats,
    Value<String>? typesJson,
    Value<String?>? statsJson,
    Value<String?>? abilitiesJson,
    Value<String?>? movesJson,
    Value<String?>? evolutionJson,
    Value<String?>? variantsJson,
    Value<String?>? eggGroupsJson,
    Value<String?>? genusEs,
    Value<String?>? genusEn,
    Value<String?>? flavorTextEs,
    Value<String?>? flavorTextEn,
    Value<String?>? habitat,
    Value<String?>? versionGroup,
    Value<int>? detailSynced,
    Value<String?>? contentHash,
  }) {
    return PokemonCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      speciesId: speciesId ?? this.speciesId,
      pokedexNumber: pokedexNumber ?? this.pokedexNumber,
      generationId: generationId ?? this.generationId,
      generationName: generationName ?? this.generationName,
      updatedAt: updatedAt ?? this.updatedAt,
      displayNameEs: displayNameEs ?? this.displayNameEs,
      displayNameEn: displayNameEn ?? this.displayNameEn,
      isDefault: isDefault ?? this.isDefault,
      isLegendary: isLegendary ?? this.isLegendary,
      isMythical: isMythical ?? this.isMythical,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      baseExperience: baseExperience ?? this.baseExperience,
      totalStats: totalStats ?? this.totalStats,
      typesJson: typesJson ?? this.typesJson,
      statsJson: statsJson ?? this.statsJson,
      abilitiesJson: abilitiesJson ?? this.abilitiesJson,
      movesJson: movesJson ?? this.movesJson,
      evolutionJson: evolutionJson ?? this.evolutionJson,
      variantsJson: variantsJson ?? this.variantsJson,
      eggGroupsJson: eggGroupsJson ?? this.eggGroupsJson,
      genusEs: genusEs ?? this.genusEs,
      genusEn: genusEn ?? this.genusEn,
      flavorTextEs: flavorTextEs ?? this.flavorTextEs,
      flavorTextEn: flavorTextEn ?? this.flavorTextEn,
      habitat: habitat ?? this.habitat,
      versionGroup: versionGroup ?? this.versionGroup,
      detailSynced: detailSynced ?? this.detailSynced,
      contentHash: contentHash ?? this.contentHash,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (speciesId.present) {
      map['species_id'] = Variable<int>(speciesId.value);
    }
    if (pokedexNumber.present) {
      map['pokedex_number'] = Variable<int>(pokedexNumber.value);
    }
    if (generationId.present) {
      map['generation_id'] = Variable<int>(generationId.value);
    }
    if (generationName.present) {
      map['generation_name'] = Variable<String>(generationName.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (displayNameEs.present) {
      map['display_name_es'] = Variable<String>(displayNameEs.value);
    }
    if (displayNameEn.present) {
      map['display_name_en'] = Variable<String>(displayNameEn.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<int>(isDefault.value);
    }
    if (isLegendary.present) {
      map['is_legendary'] = Variable<int>(isLegendary.value);
    }
    if (isMythical.present) {
      map['is_mythical'] = Variable<int>(isMythical.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (weight.present) {
      map['weight'] = Variable<int>(weight.value);
    }
    if (baseExperience.present) {
      map['base_experience'] = Variable<int>(baseExperience.value);
    }
    if (totalStats.present) {
      map['total_stats'] = Variable<int>(totalStats.value);
    }
    if (typesJson.present) {
      map['types_json'] = Variable<String>(typesJson.value);
    }
    if (statsJson.present) {
      map['stats_json'] = Variable<String>(statsJson.value);
    }
    if (abilitiesJson.present) {
      map['abilities_json'] = Variable<String>(abilitiesJson.value);
    }
    if (movesJson.present) {
      map['moves_json'] = Variable<String>(movesJson.value);
    }
    if (evolutionJson.present) {
      map['evolution_json'] = Variable<String>(evolutionJson.value);
    }
    if (variantsJson.present) {
      map['variants_json'] = Variable<String>(variantsJson.value);
    }
    if (eggGroupsJson.present) {
      map['egg_groups_json'] = Variable<String>(eggGroupsJson.value);
    }
    if (genusEs.present) {
      map['genus_es'] = Variable<String>(genusEs.value);
    }
    if (genusEn.present) {
      map['genus_en'] = Variable<String>(genusEn.value);
    }
    if (flavorTextEs.present) {
      map['flavor_text_es'] = Variable<String>(flavorTextEs.value);
    }
    if (flavorTextEn.present) {
      map['flavor_text_en'] = Variable<String>(flavorTextEn.value);
    }
    if (habitat.present) {
      map['habitat'] = Variable<String>(habitat.value);
    }
    if (versionGroup.present) {
      map['version_group'] = Variable<String>(versionGroup.value);
    }
    if (detailSynced.present) {
      map['detail_synced'] = Variable<int>(detailSynced.value);
    }
    if (contentHash.present) {
      map['content_hash'] = Variable<String>(contentHash.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PokemonCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('speciesId: $speciesId, ')
          ..write('pokedexNumber: $pokedexNumber, ')
          ..write('generationId: $generationId, ')
          ..write('generationName: $generationName, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('displayNameEs: $displayNameEs, ')
          ..write('displayNameEn: $displayNameEn, ')
          ..write('isDefault: $isDefault, ')
          ..write('isLegendary: $isLegendary, ')
          ..write('isMythical: $isMythical, ')
          ..write('height: $height, ')
          ..write('weight: $weight, ')
          ..write('baseExperience: $baseExperience, ')
          ..write('totalStats: $totalStats, ')
          ..write('typesJson: $typesJson, ')
          ..write('statsJson: $statsJson, ')
          ..write('abilitiesJson: $abilitiesJson, ')
          ..write('movesJson: $movesJson, ')
          ..write('evolutionJson: $evolutionJson, ')
          ..write('variantsJson: $variantsJson, ')
          ..write('eggGroupsJson: $eggGroupsJson, ')
          ..write('genusEs: $genusEs, ')
          ..write('genusEn: $genusEn, ')
          ..write('flavorTextEs: $flavorTextEs, ')
          ..write('flavorTextEn: $flavorTextEn, ')
          ..write('habitat: $habitat, ')
          ..write('versionGroup: $versionGroup, ')
          ..write('detailSynced: $detailSynced, ')
          ..write('contentHash: $contentHash')
          ..write(')'))
        .toString();
  }
}

class $TypeTableTable extends TypeTable
    with TableInfo<$TypeTableTable, TypeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TypeTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'type';
  @override
  VerificationContext validateIntegrity(
    Insertable<TypeData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TypeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TypeData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $TypeTableTable createAlias(String alias) {
    return $TypeTableTable(attachedDatabase, alias);
  }
}

class TypeData extends DataClass implements Insertable<TypeData> {
  final int id;
  final String name;
  const TypeData({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  TypeTableCompanion toCompanion(bool nullToAbsent) {
    return TypeTableCompanion(id: Value(id), name: Value(name));
  }

  factory TypeData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TypeData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  TypeData copyWith({int? id, String? name}) =>
      TypeData(id: id ?? this.id, name: name ?? this.name);
  TypeData copyWithCompanion(TypeTableCompanion data) {
    return TypeData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TypeData(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TypeData && other.id == this.id && other.name == this.name);
}

class TypeTableCompanion extends UpdateCompanion<TypeData> {
  final Value<int> id;
  final Value<String> name;
  const TypeTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  TypeTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<TypeData> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  TypeTableCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return TypeTableCompanion(id: id ?? this.id, name: name ?? this.name);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TypeTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $PokemonTypeTable extends PokemonType
    with TableInfo<$PokemonTypeTable, PokemonTypeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PokemonTypeTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pokemonIdMeta = const VerificationMeta(
    'pokemonId',
  );
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
    'pokemon_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pokemon (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _typeIdMeta = const VerificationMeta('typeId');
  @override
  late final GeneratedColumn<int> typeId = GeneratedColumn<int>(
    'type_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES type (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<int> slot = GeneratedColumn<int>(
    'slot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [pokemonId, typeId, slot];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pokemon_type';
  @override
  VerificationContext validateIntegrity(
    Insertable<PokemonTypeData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pokemon_id')) {
      context.handle(
        _pokemonIdMeta,
        pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pokemonIdMeta);
    }
    if (data.containsKey('type_id')) {
      context.handle(
        _typeIdMeta,
        typeId.isAcceptableOrUnknown(data['type_id']!, _typeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_typeIdMeta);
    }
    if (data.containsKey('slot')) {
      context.handle(
        _slotMeta,
        slot.isAcceptableOrUnknown(data['slot']!, _slotMeta),
      );
    } else if (isInserting) {
      context.missing(_slotMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pokemonId, typeId};
  @override
  PokemonTypeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PokemonTypeData(
      pokemonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pokemon_id'],
      )!,
      typeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}type_id'],
      )!,
      slot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot'],
      )!,
    );
  }

  @override
  $PokemonTypeTable createAlias(String alias) {
    return $PokemonTypeTable(attachedDatabase, alias);
  }
}

class PokemonTypeData extends DataClass implements Insertable<PokemonTypeData> {
  final int pokemonId;
  final int typeId;
  final int slot;
  const PokemonTypeData({
    required this.pokemonId,
    required this.typeId,
    required this.slot,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pokemon_id'] = Variable<int>(pokemonId);
    map['type_id'] = Variable<int>(typeId);
    map['slot'] = Variable<int>(slot);
    return map;
  }

  PokemonTypeCompanion toCompanion(bool nullToAbsent) {
    return PokemonTypeCompanion(
      pokemonId: Value(pokemonId),
      typeId: Value(typeId),
      slot: Value(slot),
    );
  }

  factory PokemonTypeData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PokemonTypeData(
      pokemonId: serializer.fromJson<int>(json['pokemonId']),
      typeId: serializer.fromJson<int>(json['typeId']),
      slot: serializer.fromJson<int>(json['slot']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pokemonId': serializer.toJson<int>(pokemonId),
      'typeId': serializer.toJson<int>(typeId),
      'slot': serializer.toJson<int>(slot),
    };
  }

  PokemonTypeData copyWith({int? pokemonId, int? typeId, int? slot}) =>
      PokemonTypeData(
        pokemonId: pokemonId ?? this.pokemonId,
        typeId: typeId ?? this.typeId,
        slot: slot ?? this.slot,
      );
  PokemonTypeData copyWithCompanion(PokemonTypeCompanion data) {
    return PokemonTypeData(
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      typeId: data.typeId.present ? data.typeId.value : this.typeId,
      slot: data.slot.present ? data.slot.value : this.slot,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PokemonTypeData(')
          ..write('pokemonId: $pokemonId, ')
          ..write('typeId: $typeId, ')
          ..write('slot: $slot')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(pokemonId, typeId, slot);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PokemonTypeData &&
          other.pokemonId == this.pokemonId &&
          other.typeId == this.typeId &&
          other.slot == this.slot);
}

class PokemonTypeCompanion extends UpdateCompanion<PokemonTypeData> {
  final Value<int> pokemonId;
  final Value<int> typeId;
  final Value<int> slot;
  final Value<int> rowid;
  const PokemonTypeCompanion({
    this.pokemonId = const Value.absent(),
    this.typeId = const Value.absent(),
    this.slot = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PokemonTypeCompanion.insert({
    required int pokemonId,
    required int typeId,
    required int slot,
    this.rowid = const Value.absent(),
  }) : pokemonId = Value(pokemonId),
       typeId = Value(typeId),
       slot = Value(slot);
  static Insertable<PokemonTypeData> custom({
    Expression<int>? pokemonId,
    Expression<int>? typeId,
    Expression<int>? slot,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (typeId != null) 'type_id': typeId,
      if (slot != null) 'slot': slot,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PokemonTypeCompanion copyWith({
    Value<int>? pokemonId,
    Value<int>? typeId,
    Value<int>? slot,
    Value<int>? rowid,
  }) {
    return PokemonTypeCompanion(
      pokemonId: pokemonId ?? this.pokemonId,
      typeId: typeId ?? this.typeId,
      slot: slot ?? this.slot,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (typeId.present) {
      map['type_id'] = Variable<int>(typeId.value);
    }
    if (slot.present) {
      map['slot'] = Variable<int>(slot.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PokemonTypeCompanion(')
          ..write('pokemonId: $pokemonId, ')
          ..write('typeId: $typeId, ')
          ..write('slot: $slot, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FavoriteTable extends Favorite
    with TableInfo<$FavoriteTable, FavoriteData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoriteTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pokemonIdMeta = const VerificationMeta(
    'pokemonId',
  );
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
    'pokemon_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pokemon (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [pokemonId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavoriteData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pokemon_id')) {
      context.handle(
        _pokemonIdMeta,
        pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pokemonId};
  @override
  FavoriteData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteData(
      pokemonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pokemon_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FavoriteTable createAlias(String alias) {
    return $FavoriteTable(attachedDatabase, alias);
  }
}

class FavoriteData extends DataClass implements Insertable<FavoriteData> {
  final int pokemonId;
  final int createdAt;
  const FavoriteData({required this.pokemonId, required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pokemon_id'] = Variable<int>(pokemonId);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  FavoriteCompanion toCompanion(bool nullToAbsent) {
    return FavoriteCompanion(
      pokemonId: Value(pokemonId),
      createdAt: Value(createdAt),
    );
  }

  factory FavoriteData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteData(
      pokemonId: serializer.fromJson<int>(json['pokemonId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pokemonId': serializer.toJson<int>(pokemonId),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  FavoriteData copyWith({int? pokemonId, int? createdAt}) => FavoriteData(
    pokemonId: pokemonId ?? this.pokemonId,
    createdAt: createdAt ?? this.createdAt,
  );
  FavoriteData copyWithCompanion(FavoriteCompanion data) {
    return FavoriteData(
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteData(')
          ..write('pokemonId: $pokemonId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(pokemonId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteData &&
          other.pokemonId == this.pokemonId &&
          other.createdAt == this.createdAt);
}

class FavoriteCompanion extends UpdateCompanion<FavoriteData> {
  final Value<int> pokemonId;
  final Value<int> createdAt;
  const FavoriteCompanion({
    this.pokemonId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FavoriteCompanion.insert({
    this.pokemonId = const Value.absent(),
    required int createdAt,
  }) : createdAt = Value(createdAt);
  static Insertable<FavoriteData> custom({
    Expression<int>? pokemonId,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FavoriteCompanion copyWith({Value<int>? pokemonId, Value<int>? createdAt}) {
    return FavoriteCompanion(
      pokemonId: pokemonId ?? this.pokemonId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteCompanion(')
          ..write('pokemonId: $pokemonId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SyncStateTable extends SyncState
    with TableInfo<$SyncStateTable, SyncStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _resourceMeta = const VerificationMeta(
    'resource',
  );
  @override
  late final GeneratedColumn<String> resource = GeneratedColumn<String>(
    'resource',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<int> lastSyncedAt = GeneratedColumn<int>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextPageMeta = const VerificationMeta(
    'nextPage',
  );
  @override
  late final GeneratedColumn<String> nextPage = GeneratedColumn<String>(
    'next_page',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    resource,
    lastSyncedAt,
    status,
    nextPage,
    message,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncStateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('resource')) {
      context.handle(
        _resourceMeta,
        resource.isAcceptableOrUnknown(data['resource']!, _resourceMeta),
      );
    } else if (isInserting) {
      context.missing(_resourceMeta);
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('next_page')) {
      context.handle(
        _nextPageMeta,
        nextPage.isAcceptableOrUnknown(data['next_page']!, _nextPageMeta),
      );
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {resource};
  @override
  SyncStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncStateData(
      resource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resource'],
      )!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_synced_at'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      nextPage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_page'],
      ),
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      ),
    );
  }

  @override
  $SyncStateTable createAlias(String alias) {
    return $SyncStateTable(attachedDatabase, alias);
  }
}

class SyncStateData extends DataClass implements Insertable<SyncStateData> {
  final String resource;
  final int? lastSyncedAt;
  final String? status;

  /// Estado del recurso `pokedex`: número de filas del catálogo remoto ya
  /// ingeridas (cursor del remoto). Permite reanudar la descarga tras reiniciar
  /// sin volver a bajar las páginas ya guardadas.
  final String? nextPage;
  final String? message;
  const SyncStateData({
    required this.resource,
    this.lastSyncedAt,
    this.status,
    this.nextPage,
    this.message,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['resource'] = Variable<String>(resource);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<int>(lastSyncedAt);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    if (!nullToAbsent || nextPage != null) {
      map['next_page'] = Variable<String>(nextPage);
    }
    if (!nullToAbsent || message != null) {
      map['message'] = Variable<String>(message);
    }
    return map;
  }

  SyncStateCompanion toCompanion(bool nullToAbsent) {
    return SyncStateCompanion(
      resource: Value(resource),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      nextPage: nextPage == null && nullToAbsent
          ? const Value.absent()
          : Value(nextPage),
      message: message == null && nullToAbsent
          ? const Value.absent()
          : Value(message),
    );
  }

  factory SyncStateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncStateData(
      resource: serializer.fromJson<String>(json['resource']),
      lastSyncedAt: serializer.fromJson<int?>(json['lastSyncedAt']),
      status: serializer.fromJson<String?>(json['status']),
      nextPage: serializer.fromJson<String?>(json['nextPage']),
      message: serializer.fromJson<String?>(json['message']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'resource': serializer.toJson<String>(resource),
      'lastSyncedAt': serializer.toJson<int?>(lastSyncedAt),
      'status': serializer.toJson<String?>(status),
      'nextPage': serializer.toJson<String?>(nextPage),
      'message': serializer.toJson<String?>(message),
    };
  }

  SyncStateData copyWith({
    String? resource,
    Value<int?> lastSyncedAt = const Value.absent(),
    Value<String?> status = const Value.absent(),
    Value<String?> nextPage = const Value.absent(),
    Value<String?> message = const Value.absent(),
  }) => SyncStateData(
    resource: resource ?? this.resource,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
    status: status.present ? status.value : this.status,
    nextPage: nextPage.present ? nextPage.value : this.nextPage,
    message: message.present ? message.value : this.message,
  );
  SyncStateData copyWithCompanion(SyncStateCompanion data) {
    return SyncStateData(
      resource: data.resource.present ? data.resource.value : this.resource,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      status: data.status.present ? data.status.value : this.status,
      nextPage: data.nextPage.present ? data.nextPage.value : this.nextPage,
      message: data.message.present ? data.message.value : this.message,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateData(')
          ..write('resource: $resource, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('status: $status, ')
          ..write('nextPage: $nextPage, ')
          ..write('message: $message')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(resource, lastSyncedAt, status, nextPage, message);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncStateData &&
          other.resource == this.resource &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.status == this.status &&
          other.nextPage == this.nextPage &&
          other.message == this.message);
}

class SyncStateCompanion extends UpdateCompanion<SyncStateData> {
  final Value<String> resource;
  final Value<int?> lastSyncedAt;
  final Value<String?> status;
  final Value<String?> nextPage;
  final Value<String?> message;
  final Value<int> rowid;
  const SyncStateCompanion({
    this.resource = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.nextPage = const Value.absent(),
    this.message = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncStateCompanion.insert({
    required String resource,
    this.lastSyncedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.nextPage = const Value.absent(),
    this.message = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : resource = Value(resource);
  static Insertable<SyncStateData> custom({
    Expression<String>? resource,
    Expression<int>? lastSyncedAt,
    Expression<String>? status,
    Expression<String>? nextPage,
    Expression<String>? message,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (resource != null) 'resource': resource,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (status != null) 'status': status,
      if (nextPage != null) 'next_page': nextPage,
      if (message != null) 'message': message,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncStateCompanion copyWith({
    Value<String>? resource,
    Value<int?>? lastSyncedAt,
    Value<String?>? status,
    Value<String?>? nextPage,
    Value<String?>? message,
    Value<int>? rowid,
  }) {
    return SyncStateCompanion(
      resource: resource ?? this.resource,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      status: status ?? this.status,
      nextPage: nextPage ?? this.nextPage,
      message: message ?? this.message,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (resource.present) {
      map['resource'] = Variable<String>(resource.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<int>(lastSyncedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (nextPage.present) {
      map['next_page'] = Variable<String>(nextPage.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateCompanion(')
          ..write('resource: $resource, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('status: $status, ')
          ..write('nextPage: $nextPage, ')
          ..write('message: $message, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PokemonStatTable extends PokemonStat
    with TableInfo<$PokemonStatTable, PokemonStatData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PokemonStatTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pokemonIdMeta = const VerificationMeta(
    'pokemonId',
  );
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
    'pokemon_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pokemon (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _statMeta = const VerificationMeta('stat');
  @override
  late final GeneratedColumn<String> stat = GeneratedColumn<String>(
    'stat',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseStatMeta = const VerificationMeta(
    'baseStat',
  );
  @override
  late final GeneratedColumn<int> baseStat = GeneratedColumn<int>(
    'base_stat',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [pokemonId, stat, baseStat];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pokemon_stat';
  @override
  VerificationContext validateIntegrity(
    Insertable<PokemonStatData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pokemon_id')) {
      context.handle(
        _pokemonIdMeta,
        pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pokemonIdMeta);
    }
    if (data.containsKey('stat')) {
      context.handle(
        _statMeta,
        stat.isAcceptableOrUnknown(data['stat']!, _statMeta),
      );
    } else if (isInserting) {
      context.missing(_statMeta);
    }
    if (data.containsKey('base_stat')) {
      context.handle(
        _baseStatMeta,
        baseStat.isAcceptableOrUnknown(data['base_stat']!, _baseStatMeta),
      );
    } else if (isInserting) {
      context.missing(_baseStatMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pokemonId, stat};
  @override
  PokemonStatData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PokemonStatData(
      pokemonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pokemon_id'],
      )!,
      stat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stat'],
      )!,
      baseStat: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_stat'],
      )!,
    );
  }

  @override
  $PokemonStatTable createAlias(String alias) {
    return $PokemonStatTable(attachedDatabase, alias);
  }
}

class PokemonStatData extends DataClass implements Insertable<PokemonStatData> {
  final int pokemonId;
  final String stat;
  final int baseStat;
  const PokemonStatData({
    required this.pokemonId,
    required this.stat,
    required this.baseStat,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pokemon_id'] = Variable<int>(pokemonId);
    map['stat'] = Variable<String>(stat);
    map['base_stat'] = Variable<int>(baseStat);
    return map;
  }

  PokemonStatCompanion toCompanion(bool nullToAbsent) {
    return PokemonStatCompanion(
      pokemonId: Value(pokemonId),
      stat: Value(stat),
      baseStat: Value(baseStat),
    );
  }

  factory PokemonStatData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PokemonStatData(
      pokemonId: serializer.fromJson<int>(json['pokemonId']),
      stat: serializer.fromJson<String>(json['stat']),
      baseStat: serializer.fromJson<int>(json['baseStat']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pokemonId': serializer.toJson<int>(pokemonId),
      'stat': serializer.toJson<String>(stat),
      'baseStat': serializer.toJson<int>(baseStat),
    };
  }

  PokemonStatData copyWith({int? pokemonId, String? stat, int? baseStat}) =>
      PokemonStatData(
        pokemonId: pokemonId ?? this.pokemonId,
        stat: stat ?? this.stat,
        baseStat: baseStat ?? this.baseStat,
      );
  PokemonStatData copyWithCompanion(PokemonStatCompanion data) {
    return PokemonStatData(
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      stat: data.stat.present ? data.stat.value : this.stat,
      baseStat: data.baseStat.present ? data.baseStat.value : this.baseStat,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PokemonStatData(')
          ..write('pokemonId: $pokemonId, ')
          ..write('stat: $stat, ')
          ..write('baseStat: $baseStat')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(pokemonId, stat, baseStat);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PokemonStatData &&
          other.pokemonId == this.pokemonId &&
          other.stat == this.stat &&
          other.baseStat == this.baseStat);
}

class PokemonStatCompanion extends UpdateCompanion<PokemonStatData> {
  final Value<int> pokemonId;
  final Value<String> stat;
  final Value<int> baseStat;
  final Value<int> rowid;
  const PokemonStatCompanion({
    this.pokemonId = const Value.absent(),
    this.stat = const Value.absent(),
    this.baseStat = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PokemonStatCompanion.insert({
    required int pokemonId,
    required String stat,
    required int baseStat,
    this.rowid = const Value.absent(),
  }) : pokemonId = Value(pokemonId),
       stat = Value(stat),
       baseStat = Value(baseStat);
  static Insertable<PokemonStatData> custom({
    Expression<int>? pokemonId,
    Expression<String>? stat,
    Expression<int>? baseStat,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (stat != null) 'stat': stat,
      if (baseStat != null) 'base_stat': baseStat,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PokemonStatCompanion copyWith({
    Value<int>? pokemonId,
    Value<String>? stat,
    Value<int>? baseStat,
    Value<int>? rowid,
  }) {
    return PokemonStatCompanion(
      pokemonId: pokemonId ?? this.pokemonId,
      stat: stat ?? this.stat,
      baseStat: baseStat ?? this.baseStat,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (stat.present) {
      map['stat'] = Variable<String>(stat.value);
    }
    if (baseStat.present) {
      map['base_stat'] = Variable<int>(baseStat.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PokemonStatCompanion(')
          ..write('pokemonId: $pokemonId, ')
          ..write('stat: $stat, ')
          ..write('baseStat: $baseStat, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TypeEfficacyTable extends TypeEfficacy
    with TableInfo<$TypeEfficacyTable, TypeEfficacyData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TypeEfficacyTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _damageTypeMeta = const VerificationMeta(
    'damageType',
  );
  @override
  late final GeneratedColumn<String> damageType = GeneratedColumn<String>(
    'damage_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetTypeMeta = const VerificationMeta(
    'targetType',
  );
  @override
  late final GeneratedColumn<String> targetType = GeneratedColumn<String>(
    'target_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _factorMeta = const VerificationMeta('factor');
  @override
  late final GeneratedColumn<int> factor = GeneratedColumn<int>(
    'factor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [damageType, targetType, factor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'type_efficacy';
  @override
  VerificationContext validateIntegrity(
    Insertable<TypeEfficacyData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('damage_type')) {
      context.handle(
        _damageTypeMeta,
        damageType.isAcceptableOrUnknown(data['damage_type']!, _damageTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_damageTypeMeta);
    }
    if (data.containsKey('target_type')) {
      context.handle(
        _targetTypeMeta,
        targetType.isAcceptableOrUnknown(data['target_type']!, _targetTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_targetTypeMeta);
    }
    if (data.containsKey('factor')) {
      context.handle(
        _factorMeta,
        factor.isAcceptableOrUnknown(data['factor']!, _factorMeta),
      );
    } else if (isInserting) {
      context.missing(_factorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {damageType, targetType};
  @override
  TypeEfficacyData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TypeEfficacyData(
      damageType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}damage_type'],
      )!,
      targetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_type'],
      )!,
      factor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}factor'],
      )!,
    );
  }

  @override
  $TypeEfficacyTable createAlias(String alias) {
    return $TypeEfficacyTable(attachedDatabase, alias);
  }
}

class TypeEfficacyData extends DataClass
    implements Insertable<TypeEfficacyData> {
  final String damageType;
  final String targetType;

  /// 0, 50, 100, 200 o 400 (porcentaje, como los publica PokeAPI).
  final int factor;
  const TypeEfficacyData({
    required this.damageType,
    required this.targetType,
    required this.factor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['damage_type'] = Variable<String>(damageType);
    map['target_type'] = Variable<String>(targetType);
    map['factor'] = Variable<int>(factor);
    return map;
  }

  TypeEfficacyCompanion toCompanion(bool nullToAbsent) {
    return TypeEfficacyCompanion(
      damageType: Value(damageType),
      targetType: Value(targetType),
      factor: Value(factor),
    );
  }

  factory TypeEfficacyData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TypeEfficacyData(
      damageType: serializer.fromJson<String>(json['damageType']),
      targetType: serializer.fromJson<String>(json['targetType']),
      factor: serializer.fromJson<int>(json['factor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'damageType': serializer.toJson<String>(damageType),
      'targetType': serializer.toJson<String>(targetType),
      'factor': serializer.toJson<int>(factor),
    };
  }

  TypeEfficacyData copyWith({
    String? damageType,
    String? targetType,
    int? factor,
  }) => TypeEfficacyData(
    damageType: damageType ?? this.damageType,
    targetType: targetType ?? this.targetType,
    factor: factor ?? this.factor,
  );
  TypeEfficacyData copyWithCompanion(TypeEfficacyCompanion data) {
    return TypeEfficacyData(
      damageType: data.damageType.present
          ? data.damageType.value
          : this.damageType,
      targetType: data.targetType.present
          ? data.targetType.value
          : this.targetType,
      factor: data.factor.present ? data.factor.value : this.factor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TypeEfficacyData(')
          ..write('damageType: $damageType, ')
          ..write('targetType: $targetType, ')
          ..write('factor: $factor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(damageType, targetType, factor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TypeEfficacyData &&
          other.damageType == this.damageType &&
          other.targetType == this.targetType &&
          other.factor == this.factor);
}

class TypeEfficacyCompanion extends UpdateCompanion<TypeEfficacyData> {
  final Value<String> damageType;
  final Value<String> targetType;
  final Value<int> factor;
  final Value<int> rowid;
  const TypeEfficacyCompanion({
    this.damageType = const Value.absent(),
    this.targetType = const Value.absent(),
    this.factor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TypeEfficacyCompanion.insert({
    required String damageType,
    required String targetType,
    required int factor,
    this.rowid = const Value.absent(),
  }) : damageType = Value(damageType),
       targetType = Value(targetType),
       factor = Value(factor);
  static Insertable<TypeEfficacyData> custom({
    Expression<String>? damageType,
    Expression<String>? targetType,
    Expression<int>? factor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (damageType != null) 'damage_type': damageType,
      if (targetType != null) 'target_type': targetType,
      if (factor != null) 'factor': factor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TypeEfficacyCompanion copyWith({
    Value<String>? damageType,
    Value<String>? targetType,
    Value<int>? factor,
    Value<int>? rowid,
  }) {
    return TypeEfficacyCompanion(
      damageType: damageType ?? this.damageType,
      targetType: targetType ?? this.targetType,
      factor: factor ?? this.factor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (damageType.present) {
      map['damage_type'] = Variable<String>(damageType.value);
    }
    if (targetType.present) {
      map['target_type'] = Variable<String>(targetType.value);
    }
    if (factor.present) {
      map['factor'] = Variable<int>(factor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TypeEfficacyCompanion(')
          ..write('damageType: $damageType, ')
          ..write('targetType: $targetType, ')
          ..write('factor: $factor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TriviaResultTable extends TriviaResult
    with TableInfo<$TriviaResultTable, TriviaResultData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TriviaResultTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _correctAnswersMeta = const VerificationMeta(
    'correctAnswers',
  );
  @override
  late final GeneratedColumn<int> correctAnswers = GeneratedColumn<int>(
    'correct_answers',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalQuestionsMeta = const VerificationMeta(
    'totalQuestions',
  );
  @override
  late final GeneratedColumn<int> totalQuestions = GeneratedColumn<int>(
    'total_questions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _bestStreakMeta = const VerificationMeta(
    'bestStreak',
  );
  @override
  late final GeneratedColumn<int> bestStreak = GeneratedColumn<int>(
    'best_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _playedAtMeta = const VerificationMeta(
    'playedAt',
  );
  @override
  late final GeneratedColumn<int> playedAt = GeneratedColumn<int>(
    'played_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    score,
    correctAnswers,
    totalQuestions,
    durationMs,
    bestStreak,
    playedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trivia_result';
  @override
  VerificationContext validateIntegrity(
    Insertable<TriviaResultData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreMeta);
    }
    if (data.containsKey('correct_answers')) {
      context.handle(
        _correctAnswersMeta,
        correctAnswers.isAcceptableOrUnknown(
          data['correct_answers']!,
          _correctAnswersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_correctAnswersMeta);
    }
    if (data.containsKey('total_questions')) {
      context.handle(
        _totalQuestionsMeta,
        totalQuestions.isAcceptableOrUnknown(
          data['total_questions']!,
          _totalQuestionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalQuestionsMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('best_streak')) {
      context.handle(
        _bestStreakMeta,
        bestStreak.isAcceptableOrUnknown(data['best_streak']!, _bestStreakMeta),
      );
    }
    if (data.containsKey('played_at')) {
      context.handle(
        _playedAtMeta,
        playedAt.isAcceptableOrUnknown(data['played_at']!, _playedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_playedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TriviaResultData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TriviaResultData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score'],
      )!,
      correctAnswers: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}correct_answers'],
      )!,
      totalQuestions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_questions'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      )!,
      bestStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}best_streak'],
      )!,
      playedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}played_at'],
      )!,
    );
  }

  @override
  $TriviaResultTable createAlias(String alias) {
    return $TriviaResultTable(attachedDatabase, alias);
  }
}

class TriviaResultData extends DataClass
    implements Insertable<TriviaResultData> {
  final int id;
  final int score;
  final int correctAnswers;
  final int totalQuestions;
  final int durationMs;

  /// Mejor racha de aciertos seguidos: alimenta el logro `streak_10`
  final int bestStreak;
  final int playedAt;
  const TriviaResultData({
    required this.id,
    required this.score,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.durationMs,
    required this.bestStreak,
    required this.playedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['score'] = Variable<int>(score);
    map['correct_answers'] = Variable<int>(correctAnswers);
    map['total_questions'] = Variable<int>(totalQuestions);
    map['duration_ms'] = Variable<int>(durationMs);
    map['best_streak'] = Variable<int>(bestStreak);
    map['played_at'] = Variable<int>(playedAt);
    return map;
  }

  TriviaResultCompanion toCompanion(bool nullToAbsent) {
    return TriviaResultCompanion(
      id: Value(id),
      score: Value(score),
      correctAnswers: Value(correctAnswers),
      totalQuestions: Value(totalQuestions),
      durationMs: Value(durationMs),
      bestStreak: Value(bestStreak),
      playedAt: Value(playedAt),
    );
  }

  factory TriviaResultData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TriviaResultData(
      id: serializer.fromJson<int>(json['id']),
      score: serializer.fromJson<int>(json['score']),
      correctAnswers: serializer.fromJson<int>(json['correctAnswers']),
      totalQuestions: serializer.fromJson<int>(json['totalQuestions']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      bestStreak: serializer.fromJson<int>(json['bestStreak']),
      playedAt: serializer.fromJson<int>(json['playedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'score': serializer.toJson<int>(score),
      'correctAnswers': serializer.toJson<int>(correctAnswers),
      'totalQuestions': serializer.toJson<int>(totalQuestions),
      'durationMs': serializer.toJson<int>(durationMs),
      'bestStreak': serializer.toJson<int>(bestStreak),
      'playedAt': serializer.toJson<int>(playedAt),
    };
  }

  TriviaResultData copyWith({
    int? id,
    int? score,
    int? correctAnswers,
    int? totalQuestions,
    int? durationMs,
    int? bestStreak,
    int? playedAt,
  }) => TriviaResultData(
    id: id ?? this.id,
    score: score ?? this.score,
    correctAnswers: correctAnswers ?? this.correctAnswers,
    totalQuestions: totalQuestions ?? this.totalQuestions,
    durationMs: durationMs ?? this.durationMs,
    bestStreak: bestStreak ?? this.bestStreak,
    playedAt: playedAt ?? this.playedAt,
  );
  TriviaResultData copyWithCompanion(TriviaResultCompanion data) {
    return TriviaResultData(
      id: data.id.present ? data.id.value : this.id,
      score: data.score.present ? data.score.value : this.score,
      correctAnswers: data.correctAnswers.present
          ? data.correctAnswers.value
          : this.correctAnswers,
      totalQuestions: data.totalQuestions.present
          ? data.totalQuestions.value
          : this.totalQuestions,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      bestStreak: data.bestStreak.present
          ? data.bestStreak.value
          : this.bestStreak,
      playedAt: data.playedAt.present ? data.playedAt.value : this.playedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TriviaResultData(')
          ..write('id: $id, ')
          ..write('score: $score, ')
          ..write('correctAnswers: $correctAnswers, ')
          ..write('totalQuestions: $totalQuestions, ')
          ..write('durationMs: $durationMs, ')
          ..write('bestStreak: $bestStreak, ')
          ..write('playedAt: $playedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    score,
    correctAnswers,
    totalQuestions,
    durationMs,
    bestStreak,
    playedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TriviaResultData &&
          other.id == this.id &&
          other.score == this.score &&
          other.correctAnswers == this.correctAnswers &&
          other.totalQuestions == this.totalQuestions &&
          other.durationMs == this.durationMs &&
          other.bestStreak == this.bestStreak &&
          other.playedAt == this.playedAt);
}

class TriviaResultCompanion extends UpdateCompanion<TriviaResultData> {
  final Value<int> id;
  final Value<int> score;
  final Value<int> correctAnswers;
  final Value<int> totalQuestions;
  final Value<int> durationMs;
  final Value<int> bestStreak;
  final Value<int> playedAt;
  const TriviaResultCompanion({
    this.id = const Value.absent(),
    this.score = const Value.absent(),
    this.correctAnswers = const Value.absent(),
    this.totalQuestions = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.bestStreak = const Value.absent(),
    this.playedAt = const Value.absent(),
  });
  TriviaResultCompanion.insert({
    this.id = const Value.absent(),
    required int score,
    required int correctAnswers,
    required int totalQuestions,
    this.durationMs = const Value.absent(),
    this.bestStreak = const Value.absent(),
    required int playedAt,
  }) : score = Value(score),
       correctAnswers = Value(correctAnswers),
       totalQuestions = Value(totalQuestions),
       playedAt = Value(playedAt);
  static Insertable<TriviaResultData> custom({
    Expression<int>? id,
    Expression<int>? score,
    Expression<int>? correctAnswers,
    Expression<int>? totalQuestions,
    Expression<int>? durationMs,
    Expression<int>? bestStreak,
    Expression<int>? playedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (score != null) 'score': score,
      if (correctAnswers != null) 'correct_answers': correctAnswers,
      if (totalQuestions != null) 'total_questions': totalQuestions,
      if (durationMs != null) 'duration_ms': durationMs,
      if (bestStreak != null) 'best_streak': bestStreak,
      if (playedAt != null) 'played_at': playedAt,
    });
  }

  TriviaResultCompanion copyWith({
    Value<int>? id,
    Value<int>? score,
    Value<int>? correctAnswers,
    Value<int>? totalQuestions,
    Value<int>? durationMs,
    Value<int>? bestStreak,
    Value<int>? playedAt,
  }) {
    return TriviaResultCompanion(
      id: id ?? this.id,
      score: score ?? this.score,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      durationMs: durationMs ?? this.durationMs,
      bestStreak: bestStreak ?? this.bestStreak,
      playedAt: playedAt ?? this.playedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (correctAnswers.present) {
      map['correct_answers'] = Variable<int>(correctAnswers.value);
    }
    if (totalQuestions.present) {
      map['total_questions'] = Variable<int>(totalQuestions.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (bestStreak.present) {
      map['best_streak'] = Variable<int>(bestStreak.value);
    }
    if (playedAt.present) {
      map['played_at'] = Variable<int>(playedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TriviaResultCompanion(')
          ..write('id: $id, ')
          ..write('score: $score, ')
          ..write('correctAnswers: $correctAnswers, ')
          ..write('totalQuestions: $totalQuestions, ')
          ..write('durationMs: $durationMs, ')
          ..write('bestStreak: $bestStreak, ')
          ..write('playedAt: $playedAt')
          ..write(')'))
        .toString();
  }
}

class $TriviaAnswerTable extends TriviaAnswer
    with TableInfo<$TriviaAnswerTable, TriviaAnswerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TriviaAnswerTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _resultIdMeta = const VerificationMeta(
    'resultId',
  );
  @override
  late final GeneratedColumn<int> resultId = GeneratedColumn<int>(
    'result_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES trivia_result (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _pokemonIdMeta = const VerificationMeta(
    'pokemonId',
  );
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
    'pokemon_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _correctMeta = const VerificationMeta(
    'correct',
  );
  @override
  late final GeneratedColumn<bool> correct = GeneratedColumn<bool>(
    'correct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("correct" IN (0, 1))',
    ),
  );
  static const VerificationMeta _answeredAtMeta = const VerificationMeta(
    'answeredAt',
  );
  @override
  late final GeneratedColumn<int> answeredAt = GeneratedColumn<int>(
    'answered_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    resultId,
    pokemonId,
    correct,
    answeredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trivia_answer';
  @override
  VerificationContext validateIntegrity(
    Insertable<TriviaAnswerData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('result_id')) {
      context.handle(
        _resultIdMeta,
        resultId.isAcceptableOrUnknown(data['result_id']!, _resultIdMeta),
      );
    } else if (isInserting) {
      context.missing(_resultIdMeta);
    }
    if (data.containsKey('pokemon_id')) {
      context.handle(
        _pokemonIdMeta,
        pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta),
      );
    }
    if (data.containsKey('correct')) {
      context.handle(
        _correctMeta,
        correct.isAcceptableOrUnknown(data['correct']!, _correctMeta),
      );
    } else if (isInserting) {
      context.missing(_correctMeta);
    }
    if (data.containsKey('answered_at')) {
      context.handle(
        _answeredAtMeta,
        answeredAt.isAcceptableOrUnknown(data['answered_at']!, _answeredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_answeredAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TriviaAnswerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TriviaAnswerData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      resultId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}result_id'],
      )!,
      pokemonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pokemon_id'],
      ),
      correct: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}correct'],
      )!,
      answeredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}answered_at'],
      )!,
    );
  }

  @override
  $TriviaAnswerTable createAlias(String alias) {
    return $TriviaAnswerTable(attachedDatabase, alias);
  }
}

class TriviaAnswerData extends DataClass
    implements Insertable<TriviaAnswerData> {
  final int id;
  final int resultId;
  final int? pokemonId;
  final bool correct;
  final int answeredAt;
  const TriviaAnswerData({
    required this.id,
    required this.resultId,
    this.pokemonId,
    required this.correct,
    required this.answeredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['result_id'] = Variable<int>(resultId);
    if (!nullToAbsent || pokemonId != null) {
      map['pokemon_id'] = Variable<int>(pokemonId);
    }
    map['correct'] = Variable<bool>(correct);
    map['answered_at'] = Variable<int>(answeredAt);
    return map;
  }

  TriviaAnswerCompanion toCompanion(bool nullToAbsent) {
    return TriviaAnswerCompanion(
      id: Value(id),
      resultId: Value(resultId),
      pokemonId: pokemonId == null && nullToAbsent
          ? const Value.absent()
          : Value(pokemonId),
      correct: Value(correct),
      answeredAt: Value(answeredAt),
    );
  }

  factory TriviaAnswerData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TriviaAnswerData(
      id: serializer.fromJson<int>(json['id']),
      resultId: serializer.fromJson<int>(json['resultId']),
      pokemonId: serializer.fromJson<int?>(json['pokemonId']),
      correct: serializer.fromJson<bool>(json['correct']),
      answeredAt: serializer.fromJson<int>(json['answeredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'resultId': serializer.toJson<int>(resultId),
      'pokemonId': serializer.toJson<int?>(pokemonId),
      'correct': serializer.toJson<bool>(correct),
      'answeredAt': serializer.toJson<int>(answeredAt),
    };
  }

  TriviaAnswerData copyWith({
    int? id,
    int? resultId,
    Value<int?> pokemonId = const Value.absent(),
    bool? correct,
    int? answeredAt,
  }) => TriviaAnswerData(
    id: id ?? this.id,
    resultId: resultId ?? this.resultId,
    pokemonId: pokemonId.present ? pokemonId.value : this.pokemonId,
    correct: correct ?? this.correct,
    answeredAt: answeredAt ?? this.answeredAt,
  );
  TriviaAnswerData copyWithCompanion(TriviaAnswerCompanion data) {
    return TriviaAnswerData(
      id: data.id.present ? data.id.value : this.id,
      resultId: data.resultId.present ? data.resultId.value : this.resultId,
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      correct: data.correct.present ? data.correct.value : this.correct,
      answeredAt: data.answeredAt.present
          ? data.answeredAt.value
          : this.answeredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TriviaAnswerData(')
          ..write('id: $id, ')
          ..write('resultId: $resultId, ')
          ..write('pokemonId: $pokemonId, ')
          ..write('correct: $correct, ')
          ..write('answeredAt: $answeredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, resultId, pokemonId, correct, answeredAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TriviaAnswerData &&
          other.id == this.id &&
          other.resultId == this.resultId &&
          other.pokemonId == this.pokemonId &&
          other.correct == this.correct &&
          other.answeredAt == this.answeredAt);
}

class TriviaAnswerCompanion extends UpdateCompanion<TriviaAnswerData> {
  final Value<int> id;
  final Value<int> resultId;
  final Value<int?> pokemonId;
  final Value<bool> correct;
  final Value<int> answeredAt;
  const TriviaAnswerCompanion({
    this.id = const Value.absent(),
    this.resultId = const Value.absent(),
    this.pokemonId = const Value.absent(),
    this.correct = const Value.absent(),
    this.answeredAt = const Value.absent(),
  });
  TriviaAnswerCompanion.insert({
    this.id = const Value.absent(),
    required int resultId,
    this.pokemonId = const Value.absent(),
    required bool correct,
    required int answeredAt,
  }) : resultId = Value(resultId),
       correct = Value(correct),
       answeredAt = Value(answeredAt);
  static Insertable<TriviaAnswerData> custom({
    Expression<int>? id,
    Expression<int>? resultId,
    Expression<int>? pokemonId,
    Expression<bool>? correct,
    Expression<int>? answeredAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resultId != null) 'result_id': resultId,
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (correct != null) 'correct': correct,
      if (answeredAt != null) 'answered_at': answeredAt,
    });
  }

  TriviaAnswerCompanion copyWith({
    Value<int>? id,
    Value<int>? resultId,
    Value<int?>? pokemonId,
    Value<bool>? correct,
    Value<int>? answeredAt,
  }) {
    return TriviaAnswerCompanion(
      id: id ?? this.id,
      resultId: resultId ?? this.resultId,
      pokemonId: pokemonId ?? this.pokemonId,
      correct: correct ?? this.correct,
      answeredAt: answeredAt ?? this.answeredAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (resultId.present) {
      map['result_id'] = Variable<int>(resultId.value);
    }
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (correct.present) {
      map['correct'] = Variable<bool>(correct.value);
    }
    if (answeredAt.present) {
      map['answered_at'] = Variable<int>(answeredAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TriviaAnswerCompanion(')
          ..write('id: $id, ')
          ..write('resultId: $resultId, ')
          ..write('pokemonId: $pokemonId, ')
          ..write('correct: $correct, ')
          ..write('answeredAt: $answeredAt')
          ..write(')'))
        .toString();
  }
}

class $AchievementTable extends Achievement
    with TableInfo<$AchievementTable, AchievementData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AchievementTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unlockedAtMeta = const VerificationMeta(
    'unlockedAt',
  );
  @override
  late final GeneratedColumn<int> unlockedAt = GeneratedColumn<int>(
    'unlocked_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [code, unlockedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'achievement';
  @override
  VerificationContext validateIntegrity(
    Insertable<AchievementData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('unlocked_at')) {
      context.handle(
        _unlockedAtMeta,
        unlockedAt.isAcceptableOrUnknown(data['unlocked_at']!, _unlockedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_unlockedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {code};
  @override
  AchievementData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AchievementData(
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      unlockedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unlocked_at'],
      )!,
    );
  }

  @override
  $AchievementTable createAlias(String alias) {
    return $AchievementTable(attachedDatabase, alias);
  }
}

class AchievementData extends DataClass implements Insertable<AchievementData> {
  final String code;
  final int unlockedAt;
  const AchievementData({required this.code, required this.unlockedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['code'] = Variable<String>(code);
    map['unlocked_at'] = Variable<int>(unlockedAt);
    return map;
  }

  AchievementCompanion toCompanion(bool nullToAbsent) {
    return AchievementCompanion(
      code: Value(code),
      unlockedAt: Value(unlockedAt),
    );
  }

  factory AchievementData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AchievementData(
      code: serializer.fromJson<String>(json['code']),
      unlockedAt: serializer.fromJson<int>(json['unlockedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'code': serializer.toJson<String>(code),
      'unlockedAt': serializer.toJson<int>(unlockedAt),
    };
  }

  AchievementData copyWith({String? code, int? unlockedAt}) => AchievementData(
    code: code ?? this.code,
    unlockedAt: unlockedAt ?? this.unlockedAt,
  );
  AchievementData copyWithCompanion(AchievementCompanion data) {
    return AchievementData(
      code: data.code.present ? data.code.value : this.code,
      unlockedAt: data.unlockedAt.present
          ? data.unlockedAt.value
          : this.unlockedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AchievementData(')
          ..write('code: $code, ')
          ..write('unlockedAt: $unlockedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(code, unlockedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AchievementData &&
          other.code == this.code &&
          other.unlockedAt == this.unlockedAt);
}

class AchievementCompanion extends UpdateCompanion<AchievementData> {
  final Value<String> code;
  final Value<int> unlockedAt;
  final Value<int> rowid;
  const AchievementCompanion({
    this.code = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AchievementCompanion.insert({
    required String code,
    required int unlockedAt,
    this.rowid = const Value.absent(),
  }) : code = Value(code),
       unlockedAt = Value(unlockedAt);
  static Insertable<AchievementData> custom({
    Expression<String>? code,
    Expression<int>? unlockedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (code != null) 'code': code,
      if (unlockedAt != null) 'unlocked_at': unlockedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AchievementCompanion copyWith({
    Value<String>? code,
    Value<int>? unlockedAt,
    Value<int>? rowid,
  }) {
    return AchievementCompanion(
      code: code ?? this.code,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (unlockedAt.present) {
      map['unlocked_at'] = Variable<int>(unlockedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AchievementCompanion(')
          ..write('code: $code, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PokemonAbilityTableTable extends PokemonAbilityTable
    with TableInfo<$PokemonAbilityTableTable, PokemonAbilityRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PokemonAbilityTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pokemonIdMeta = const VerificationMeta(
    'pokemonId',
  );
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
    'pokemon_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pokemon (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _abilityNameMeta = const VerificationMeta(
    'abilityName',
  );
  @override
  late final GeneratedColumn<String> abilityName = GeneratedColumn<String>(
    'ability_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEsMeta = const VerificationMeta('nameEs');
  @override
  late final GeneratedColumn<String> nameEs = GeneratedColumn<String>(
    'name_es',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isHiddenMeta = const VerificationMeta(
    'isHidden',
  );
  @override
  late final GeneratedColumn<int> isHidden = GeneratedColumn<int>(
    'is_hidden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<int> slot = GeneratedColumn<int>(
    'slot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [
    pokemonId,
    abilityName,
    nameEs,
    nameEn,
    isHidden,
    slot,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pokemon_ability';
  @override
  VerificationContext validateIntegrity(
    Insertable<PokemonAbilityRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pokemon_id')) {
      context.handle(
        _pokemonIdMeta,
        pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pokemonIdMeta);
    }
    if (data.containsKey('ability_name')) {
      context.handle(
        _abilityNameMeta,
        abilityName.isAcceptableOrUnknown(
          data['ability_name']!,
          _abilityNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_abilityNameMeta);
    }
    if (data.containsKey('name_es')) {
      context.handle(
        _nameEsMeta,
        nameEs.isAcceptableOrUnknown(data['name_es']!, _nameEsMeta),
      );
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    }
    if (data.containsKey('is_hidden')) {
      context.handle(
        _isHiddenMeta,
        isHidden.isAcceptableOrUnknown(data['is_hidden']!, _isHiddenMeta),
      );
    }
    if (data.containsKey('slot')) {
      context.handle(
        _slotMeta,
        slot.isAcceptableOrUnknown(data['slot']!, _slotMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pokemonId, abilityName};
  @override
  PokemonAbilityRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PokemonAbilityRow(
      pokemonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pokemon_id'],
      )!,
      abilityName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ability_name'],
      )!,
      nameEs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_es'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      isHidden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}is_hidden'],
      )!,
      slot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot'],
      )!,
    );
  }

  @override
  $PokemonAbilityTableTable createAlias(String alias) {
    return $PokemonAbilityTableTable(attachedDatabase, alias);
  }
}

class PokemonAbilityRow extends DataClass
    implements Insertable<PokemonAbilityRow> {
  final int pokemonId;

  /// Slug de PokeAPI (`static`, `lightning-rod`…): es la clave del filtro
  final String abilityName;
  final String nameEs;
  final String nameEn;
  final int isHidden;
  final int slot;
  const PokemonAbilityRow({
    required this.pokemonId,
    required this.abilityName,
    required this.nameEs,
    required this.nameEn,
    required this.isHidden,
    required this.slot,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pokemon_id'] = Variable<int>(pokemonId);
    map['ability_name'] = Variable<String>(abilityName);
    map['name_es'] = Variable<String>(nameEs);
    map['name_en'] = Variable<String>(nameEn);
    map['is_hidden'] = Variable<int>(isHidden);
    map['slot'] = Variable<int>(slot);
    return map;
  }

  PokemonAbilityTableCompanion toCompanion(bool nullToAbsent) {
    return PokemonAbilityTableCompanion(
      pokemonId: Value(pokemonId),
      abilityName: Value(abilityName),
      nameEs: Value(nameEs),
      nameEn: Value(nameEn),
      isHidden: Value(isHidden),
      slot: Value(slot),
    );
  }

  factory PokemonAbilityRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PokemonAbilityRow(
      pokemonId: serializer.fromJson<int>(json['pokemonId']),
      abilityName: serializer.fromJson<String>(json['abilityName']),
      nameEs: serializer.fromJson<String>(json['nameEs']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      isHidden: serializer.fromJson<int>(json['isHidden']),
      slot: serializer.fromJson<int>(json['slot']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pokemonId': serializer.toJson<int>(pokemonId),
      'abilityName': serializer.toJson<String>(abilityName),
      'nameEs': serializer.toJson<String>(nameEs),
      'nameEn': serializer.toJson<String>(nameEn),
      'isHidden': serializer.toJson<int>(isHidden),
      'slot': serializer.toJson<int>(slot),
    };
  }

  PokemonAbilityRow copyWith({
    int? pokemonId,
    String? abilityName,
    String? nameEs,
    String? nameEn,
    int? isHidden,
    int? slot,
  }) => PokemonAbilityRow(
    pokemonId: pokemonId ?? this.pokemonId,
    abilityName: abilityName ?? this.abilityName,
    nameEs: nameEs ?? this.nameEs,
    nameEn: nameEn ?? this.nameEn,
    isHidden: isHidden ?? this.isHidden,
    slot: slot ?? this.slot,
  );
  PokemonAbilityRow copyWithCompanion(PokemonAbilityTableCompanion data) {
    return PokemonAbilityRow(
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      abilityName: data.abilityName.present
          ? data.abilityName.value
          : this.abilityName,
      nameEs: data.nameEs.present ? data.nameEs.value : this.nameEs,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      isHidden: data.isHidden.present ? data.isHidden.value : this.isHidden,
      slot: data.slot.present ? data.slot.value : this.slot,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PokemonAbilityRow(')
          ..write('pokemonId: $pokemonId, ')
          ..write('abilityName: $abilityName, ')
          ..write('nameEs: $nameEs, ')
          ..write('nameEn: $nameEn, ')
          ..write('isHidden: $isHidden, ')
          ..write('slot: $slot')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(pokemonId, abilityName, nameEs, nameEn, isHidden, slot);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PokemonAbilityRow &&
          other.pokemonId == this.pokemonId &&
          other.abilityName == this.abilityName &&
          other.nameEs == this.nameEs &&
          other.nameEn == this.nameEn &&
          other.isHidden == this.isHidden &&
          other.slot == this.slot);
}

class PokemonAbilityTableCompanion extends UpdateCompanion<PokemonAbilityRow> {
  final Value<int> pokemonId;
  final Value<String> abilityName;
  final Value<String> nameEs;
  final Value<String> nameEn;
  final Value<int> isHidden;
  final Value<int> slot;
  final Value<int> rowid;
  const PokemonAbilityTableCompanion({
    this.pokemonId = const Value.absent(),
    this.abilityName = const Value.absent(),
    this.nameEs = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.isHidden = const Value.absent(),
    this.slot = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PokemonAbilityTableCompanion.insert({
    required int pokemonId,
    required String abilityName,
    this.nameEs = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.isHidden = const Value.absent(),
    this.slot = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : pokemonId = Value(pokemonId),
       abilityName = Value(abilityName);
  static Insertable<PokemonAbilityRow> custom({
    Expression<int>? pokemonId,
    Expression<String>? abilityName,
    Expression<String>? nameEs,
    Expression<String>? nameEn,
    Expression<int>? isHidden,
    Expression<int>? slot,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (abilityName != null) 'ability_name': abilityName,
      if (nameEs != null) 'name_es': nameEs,
      if (nameEn != null) 'name_en': nameEn,
      if (isHidden != null) 'is_hidden': isHidden,
      if (slot != null) 'slot': slot,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PokemonAbilityTableCompanion copyWith({
    Value<int>? pokemonId,
    Value<String>? abilityName,
    Value<String>? nameEs,
    Value<String>? nameEn,
    Value<int>? isHidden,
    Value<int>? slot,
    Value<int>? rowid,
  }) {
    return PokemonAbilityTableCompanion(
      pokemonId: pokemonId ?? this.pokemonId,
      abilityName: abilityName ?? this.abilityName,
      nameEs: nameEs ?? this.nameEs,
      nameEn: nameEn ?? this.nameEn,
      isHidden: isHidden ?? this.isHidden,
      slot: slot ?? this.slot,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (abilityName.present) {
      map['ability_name'] = Variable<String>(abilityName.value);
    }
    if (nameEs.present) {
      map['name_es'] = Variable<String>(nameEs.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (isHidden.present) {
      map['is_hidden'] = Variable<int>(isHidden.value);
    }
    if (slot.present) {
      map['slot'] = Variable<int>(slot.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PokemonAbilityTableCompanion(')
          ..write('pokemonId: $pokemonId, ')
          ..write('abilityName: $abilityName, ')
          ..write('nameEs: $nameEs, ')
          ..write('nameEn: $nameEn, ')
          ..write('isHidden: $isHidden, ')
          ..write('slot: $slot, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PokemonTable pokemon = $PokemonTable(this);
  late final $TypeTableTable typeTable = $TypeTableTable(this);
  late final $PokemonTypeTable pokemonType = $PokemonTypeTable(this);
  late final $FavoriteTable favorite = $FavoriteTable(this);
  late final $SyncStateTable syncState = $SyncStateTable(this);
  late final $PokemonStatTable pokemonStat = $PokemonStatTable(this);
  late final $TypeEfficacyTable typeEfficacy = $TypeEfficacyTable(this);
  late final $TriviaResultTable triviaResult = $TriviaResultTable(this);
  late final $TriviaAnswerTable triviaAnswer = $TriviaAnswerTable(this);
  late final $AchievementTable achievement = $AchievementTable(this);
  late final $PokemonAbilityTableTable pokemonAbilityTable =
      $PokemonAbilityTableTable(this);
  late final Index idxPokemonName = Index(
    'idx_pokemon_name',
    'CREATE INDEX idx_pokemon_name ON pokemon (name)',
  );
  late final Index idxPokemonDex = Index(
    'idx_pokemon_dex',
    'CREATE INDEX idx_pokemon_dex ON pokemon (pokedex_number)',
  );
  late final Index idxPokemonSpecies = Index(
    'idx_pokemon_species',
    'CREATE INDEX idx_pokemon_species ON pokemon (species_id)',
  );
  late final Index idxPokemonGeneration = Index(
    'idx_pokemon_generation',
    'CREATE INDEX idx_pokemon_generation ON pokemon (generation_id)',
  );
  late final Index idxPokemonTotal = Index(
    'idx_pokemon_total',
    'CREATE INDEX idx_pokemon_total ON pokemon (total_stats)',
  );
  late final Index idxPokemonTypeType = Index(
    'idx_pokemon_type_type',
    'CREATE INDEX idx_pokemon_type_type ON pokemon_type (type_id)',
  );
  late final Index idxTriviaAnswerResult = Index(
    'idx_trivia_answer_result',
    'CREATE INDEX idx_trivia_answer_result ON trivia_answer (result_id)',
  );
  late final Index idxPokemonAbilityName = Index(
    'idx_pokemon_ability_name',
    'CREATE INDEX idx_pokemon_ability_name ON pokemon_ability (ability_name)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    pokemon,
    typeTable,
    pokemonType,
    favorite,
    syncState,
    pokemonStat,
    typeEfficacy,
    triviaResult,
    triviaAnswer,
    achievement,
    pokemonAbilityTable,
    idxPokemonName,
    idxPokemonDex,
    idxPokemonSpecies,
    idxPokemonGeneration,
    idxPokemonTotal,
    idxPokemonTypeType,
    idxTriviaAnswerResult,
    idxPokemonAbilityName,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'pokemon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('pokemon_type', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'type',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('pokemon_type', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'pokemon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('favorite', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'pokemon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('pokemon_stat', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'trivia_result',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('trivia_answer', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'pokemon',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('pokemon_ability', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$PokemonTableCreateCompanionBuilder = PokemonCompanion Function({
  Value<int> id,
  required String name,
  required int speciesId,
  required int pokedexNumber,
  Value<int?> generationId,
  Value<String?> generationName,
  required int updatedAt,
  Value<String?> displayNameEs,
  Value<String?> displayNameEn,
  Value<int> isDefault,
  Value<int> isLegendary,
  Value<int> isMythical,
  Value<int?> height,
  Value<int?> weight,
  Value<int?> baseExperience,
  Value<int> totalStats,
  Value<String> typesJson,
  Value<String?> statsJson,
  Value<String?> abilitiesJson,
  Value<String?> movesJson,
  Value<String?> evolutionJson,
  Value<String?> variantsJson,
  Value<String?> eggGroupsJson,
  Value<String?> genusEs,
  Value<String?> genusEn,
  Value<String?> flavorTextEs,
  Value<String?> flavorTextEn,
  Value<String?> habitat,
  Value<String?> versionGroup,
  Value<int> detailSynced,
  Value<String?> contentHash,
});
typedef $$PokemonTableUpdateCompanionBuilder = PokemonCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int> speciesId,
  Value<int> pokedexNumber,
  Value<int?> generationId,
  Value<String?> generationName,
  Value<int> updatedAt,
  Value<String?> displayNameEs,
  Value<String?> displayNameEn,
  Value<int> isDefault,
  Value<int> isLegendary,
  Value<int> isMythical,
  Value<int?> height,
  Value<int?> weight,
  Value<int?> baseExperience,
  Value<int> totalStats,
  Value<String> typesJson,
  Value<String?> statsJson,
  Value<String?> abilitiesJson,
  Value<String?> movesJson,
  Value<String?> evolutionJson,
  Value<String?> variantsJson,
  Value<String?> eggGroupsJson,
  Value<String?> genusEs,
  Value<String?> genusEn,
  Value<String?> flavorTextEs,
  Value<String?> flavorTextEn,
  Value<String?> habitat,
  Value<String?> versionGroup,
  Value<int> detailSynced,
  Value<String?> contentHash,
});

final class $$PokemonTableReferences
    extends BaseReferences<_$AppDatabase, $PokemonTable, PokemonData> {
  $$PokemonTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PokemonTypeTable, List<PokemonTypeData>>
  _pokemonTypeRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pokemonType,
    aliasName: 'pokemon__id__pokemon_type__pokemon_id',
  );

  $$PokemonTypeTableProcessedTableManager get pokemonTypeRefs {
    final manager = $$PokemonTypeTableTableManager(
      $_db,
      $_db.pokemonType,
    ).filter((f) => f.pokemonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_pokemonTypeRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FavoriteTable, List<FavoriteData>>
  _favoriteRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.favorite,
    aliasName: 'pokemon__id__favorite__pokemon_id',
  );

  $$FavoriteTableProcessedTableManager get favoriteRefs {
    final manager = $$FavoriteTableTableManager(
      $_db,
      $_db.favorite,
    ).filter((f) => f.pokemonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_favoriteRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PokemonStatTable, List<PokemonStatData>>
  _pokemonStatRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pokemonStat,
    aliasName: 'pokemon__id__pokemon_stat__pokemon_id',
  );

  $$PokemonStatTableProcessedTableManager get pokemonStatRefs {
    final manager = $$PokemonStatTableTableManager(
      $_db,
      $_db.pokemonStat,
    ).filter((f) => f.pokemonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_pokemonStatRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PokemonAbilityTableTable, List<PokemonAbilityRow>>
  _pokemonAbilityTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.pokemonAbilityTable,
        aliasName: 'pokemon__id__pokemon_ability__pokemon_id',
      );

  $$PokemonAbilityTableTableProcessedTableManager get pokemonAbilityTableRefs {
    final manager = $$PokemonAbilityTableTableTableManager(
      $_db,
      $_db.pokemonAbilityTable,
    ).filter((f) => f.pokemonId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _pokemonAbilityTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PokemonTableFilterComposer
    extends Composer<_$AppDatabase, $PokemonTable> {
  $$PokemonTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pokedexNumber => $composableBuilder(
    column: $table.pokedexNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get generationId => $composableBuilder(
    column: $table.generationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get generationName => $composableBuilder(
    column: $table.generationName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayNameEs => $composableBuilder(
    column: $table.displayNameEs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayNameEn => $composableBuilder(
    column: $table.displayNameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isLegendary => $composableBuilder(
    column: $table.isLegendary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isMythical => $composableBuilder(
    column: $table.isMythical,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseExperience => $composableBuilder(
    column: $table.baseExperience,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalStats => $composableBuilder(
    column: $table.totalStats,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typesJson => $composableBuilder(
    column: $table.typesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get statsJson => $composableBuilder(
    column: $table.statsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get abilitiesJson => $composableBuilder(
    column: $table.abilitiesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get movesJson => $composableBuilder(
    column: $table.movesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get evolutionJson => $composableBuilder(
    column: $table.evolutionJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get variantsJson => $composableBuilder(
    column: $table.variantsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eggGroupsJson => $composableBuilder(
    column: $table.eggGroupsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genusEs => $composableBuilder(
    column: $table.genusEs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genusEn => $composableBuilder(
    column: $table.genusEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flavorTextEs => $composableBuilder(
    column: $table.flavorTextEs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flavorTextEn => $composableBuilder(
    column: $table.flavorTextEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get habitat => $composableBuilder(
    column: $table.habitat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get versionGroup => $composableBuilder(
    column: $table.versionGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get detailSynced => $composableBuilder(
    column: $table.detailSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentHash => $composableBuilder(
    column: $table.contentHash,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> pokemonTypeRefs(
    Expression<bool> Function($$PokemonTypeTableFilterComposer f) f,
  ) {
    final $$PokemonTypeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pokemonType,
      getReferencedColumn: (t) => t.pokemonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTypeTableFilterComposer(
            $db: $db,
            $table: $db.pokemonType,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> favoriteRefs(
    Expression<bool> Function($$FavoriteTableFilterComposer f) f,
  ) {
    final $$FavoriteTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.favorite,
      getReferencedColumn: (t) => t.pokemonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FavoriteTableFilterComposer(
            $db: $db,
            $table: $db.favorite,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pokemonStatRefs(
    Expression<bool> Function($$PokemonStatTableFilterComposer f) f,
  ) {
    final $$PokemonStatTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pokemonStat,
      getReferencedColumn: (t) => t.pokemonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonStatTableFilterComposer(
            $db: $db,
            $table: $db.pokemonStat,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pokemonAbilityTableRefs(
    Expression<bool> Function($$PokemonAbilityTableTableFilterComposer f) f,
  ) {
    final $$PokemonAbilityTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pokemonAbilityTable,
      getReferencedColumn: (t) => t.pokemonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonAbilityTableTableFilterComposer(
            $db: $db,
            $table: $db.pokemonAbilityTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PokemonTableOrderingComposer
    extends Composer<_$AppDatabase, $PokemonTable> {
  $$PokemonTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pokedexNumber => $composableBuilder(
    column: $table.pokedexNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get generationId => $composableBuilder(
    column: $table.generationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get generationName => $composableBuilder(
    column: $table.generationName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayNameEs => $composableBuilder(
    column: $table.displayNameEs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayNameEn => $composableBuilder(
    column: $table.displayNameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isLegendary => $composableBuilder(
    column: $table.isLegendary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isMythical => $composableBuilder(
    column: $table.isMythical,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get height => $composableBuilder(
    column: $table.height,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseExperience => $composableBuilder(
    column: $table.baseExperience,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalStats => $composableBuilder(
    column: $table.totalStats,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typesJson => $composableBuilder(
    column: $table.typesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statsJson => $composableBuilder(
    column: $table.statsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get abilitiesJson => $composableBuilder(
    column: $table.abilitiesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get movesJson => $composableBuilder(
    column: $table.movesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evolutionJson => $composableBuilder(
    column: $table.evolutionJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get variantsJson => $composableBuilder(
    column: $table.variantsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eggGroupsJson => $composableBuilder(
    column: $table.eggGroupsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genusEs => $composableBuilder(
    column: $table.genusEs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genusEn => $composableBuilder(
    column: $table.genusEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flavorTextEs => $composableBuilder(
    column: $table.flavorTextEs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flavorTextEn => $composableBuilder(
    column: $table.flavorTextEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get habitat => $composableBuilder(
    column: $table.habitat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get versionGroup => $composableBuilder(
    column: $table.versionGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get detailSynced => $composableBuilder(
    column: $table.detailSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentHash => $composableBuilder(
    column: $table.contentHash,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PokemonTableAnnotationComposer
    extends Composer<_$AppDatabase, $PokemonTable> {
  $$PokemonTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get speciesId =>
      $composableBuilder(column: $table.speciesId, builder: (column) => column);

  GeneratedColumn<int> get pokedexNumber => $composableBuilder(
    column: $table.pokedexNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get generationId => $composableBuilder(
    column: $table.generationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get generationName => $composableBuilder(
    column: $table.generationName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get displayNameEs => $composableBuilder(
    column: $table.displayNameEs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayNameEn => $composableBuilder(
    column: $table.displayNameEn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<int> get isLegendary => $composableBuilder(
    column: $table.isLegendary,
    builder: (column) => column,
  );

  GeneratedColumn<int> get isMythical => $composableBuilder(
    column: $table.isMythical,
    builder: (column) => column,
  );

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<int> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  GeneratedColumn<int> get baseExperience => $composableBuilder(
    column: $table.baseExperience,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalStats => $composableBuilder(
    column: $table.totalStats,
    builder: (column) => column,
  );

  GeneratedColumn<String> get typesJson =>
      $composableBuilder(column: $table.typesJson, builder: (column) => column);

  GeneratedColumn<String> get statsJson =>
      $composableBuilder(column: $table.statsJson, builder: (column) => column);

  GeneratedColumn<String> get abilitiesJson => $composableBuilder(
    column: $table.abilitiesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get movesJson =>
      $composableBuilder(column: $table.movesJson, builder: (column) => column);

  GeneratedColumn<String> get evolutionJson => $composableBuilder(
    column: $table.evolutionJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get variantsJson => $composableBuilder(
    column: $table.variantsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eggGroupsJson => $composableBuilder(
    column: $table.eggGroupsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get genusEs =>
      $composableBuilder(column: $table.genusEs, builder: (column) => column);

  GeneratedColumn<String> get genusEn =>
      $composableBuilder(column: $table.genusEn, builder: (column) => column);

  GeneratedColumn<String> get flavorTextEs => $composableBuilder(
    column: $table.flavorTextEs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get flavorTextEn => $composableBuilder(
    column: $table.flavorTextEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get habitat =>
      $composableBuilder(column: $table.habitat, builder: (column) => column);

  GeneratedColumn<String> get versionGroup => $composableBuilder(
    column: $table.versionGroup,
    builder: (column) => column,
  );

  GeneratedColumn<int> get detailSynced => $composableBuilder(
    column: $table.detailSynced,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contentHash => $composableBuilder(
    column: $table.contentHash,
    builder: (column) => column,
  );

  Expression<T> pokemonTypeRefs<T extends Object>(
    Expression<T> Function($$PokemonTypeTableAnnotationComposer a) f,
  ) {
    final $$PokemonTypeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pokemonType,
      getReferencedColumn: (t) => t.pokemonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTypeTableAnnotationComposer(
            $db: $db,
            $table: $db.pokemonType,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> favoriteRefs<T extends Object>(
    Expression<T> Function($$FavoriteTableAnnotationComposer a) f,
  ) {
    final $$FavoriteTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.favorite,
      getReferencedColumn: (t) => t.pokemonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FavoriteTableAnnotationComposer(
            $db: $db,
            $table: $db.favorite,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pokemonStatRefs<T extends Object>(
    Expression<T> Function($$PokemonStatTableAnnotationComposer a) f,
  ) {
    final $$PokemonStatTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pokemonStat,
      getReferencedColumn: (t) => t.pokemonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonStatTableAnnotationComposer(
            $db: $db,
            $table: $db.pokemonStat,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pokemonAbilityTableRefs<T extends Object>(
    Expression<T> Function($$PokemonAbilityTableTableAnnotationComposer a) f,
  ) {
    final $$PokemonAbilityTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.pokemonAbilityTable,
          getReferencedColumn: (t) => t.pokemonId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PokemonAbilityTableTableAnnotationComposer(
                $db: $db,
                $table: $db.pokemonAbilityTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PokemonTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PokemonTable,
          PokemonData,
          $$PokemonTableFilterComposer,
          $$PokemonTableOrderingComposer,
          $$PokemonTableAnnotationComposer,
          $$PokemonTableCreateCompanionBuilder,
          $$PokemonTableUpdateCompanionBuilder,
          (PokemonData, $$PokemonTableReferences),
          PokemonData,
          PrefetchHooks Function({
            bool pokemonTypeRefs,
            bool favoriteRefs,
            bool pokemonStatRefs,
            bool pokemonAbilityTableRefs,
          })
        > {
  $$PokemonTableTableManager(_$AppDatabase db, $PokemonTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PokemonTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PokemonTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PokemonTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> speciesId = const Value.absent(),
                Value<int> pokedexNumber = const Value.absent(),
                Value<int?> generationId = const Value.absent(),
                Value<String?> generationName = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String?> displayNameEs = const Value.absent(),
                Value<String?> displayNameEn = const Value.absent(),
                Value<int> isDefault = const Value.absent(),
                Value<int> isLegendary = const Value.absent(),
                Value<int> isMythical = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<int?> weight = const Value.absent(),
                Value<int?> baseExperience = const Value.absent(),
                Value<int> totalStats = const Value.absent(),
                Value<String> typesJson = const Value.absent(),
                Value<String?> statsJson = const Value.absent(),
                Value<String?> abilitiesJson = const Value.absent(),
                Value<String?> movesJson = const Value.absent(),
                Value<String?> evolutionJson = const Value.absent(),
                Value<String?> variantsJson = const Value.absent(),
                Value<String?> eggGroupsJson = const Value.absent(),
                Value<String?> genusEs = const Value.absent(),
                Value<String?> genusEn = const Value.absent(),
                Value<String?> flavorTextEs = const Value.absent(),
                Value<String?> flavorTextEn = const Value.absent(),
                Value<String?> habitat = const Value.absent(),
                Value<String?> versionGroup = const Value.absent(),
                Value<int> detailSynced = const Value.absent(),
                Value<String?> contentHash = const Value.absent(),
              }) => PokemonCompanion(
                id: id,
                name: name,
                speciesId: speciesId,
                pokedexNumber: pokedexNumber,
                generationId: generationId,
                generationName: generationName,
                updatedAt: updatedAt,
                displayNameEs: displayNameEs,
                displayNameEn: displayNameEn,
                isDefault: isDefault,
                isLegendary: isLegendary,
                isMythical: isMythical,
                height: height,
                weight: weight,
                baseExperience: baseExperience,
                totalStats: totalStats,
                typesJson: typesJson,
                statsJson: statsJson,
                abilitiesJson: abilitiesJson,
                movesJson: movesJson,
                evolutionJson: evolutionJson,
                variantsJson: variantsJson,
                eggGroupsJson: eggGroupsJson,
                genusEs: genusEs,
                genusEn: genusEn,
                flavorTextEs: flavorTextEs,
                flavorTextEn: flavorTextEn,
                habitat: habitat,
                versionGroup: versionGroup,
                detailSynced: detailSynced,
                contentHash: contentHash,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int speciesId,
                required int pokedexNumber,
                Value<int?> generationId = const Value.absent(),
                Value<String?> generationName = const Value.absent(),
                required int updatedAt,
                Value<String?> displayNameEs = const Value.absent(),
                Value<String?> displayNameEn = const Value.absent(),
                Value<int> isDefault = const Value.absent(),
                Value<int> isLegendary = const Value.absent(),
                Value<int> isMythical = const Value.absent(),
                Value<int?> height = const Value.absent(),
                Value<int?> weight = const Value.absent(),
                Value<int?> baseExperience = const Value.absent(),
                Value<int> totalStats = const Value.absent(),
                Value<String> typesJson = const Value.absent(),
                Value<String?> statsJson = const Value.absent(),
                Value<String?> abilitiesJson = const Value.absent(),
                Value<String?> movesJson = const Value.absent(),
                Value<String?> evolutionJson = const Value.absent(),
                Value<String?> variantsJson = const Value.absent(),
                Value<String?> eggGroupsJson = const Value.absent(),
                Value<String?> genusEs = const Value.absent(),
                Value<String?> genusEn = const Value.absent(),
                Value<String?> flavorTextEs = const Value.absent(),
                Value<String?> flavorTextEn = const Value.absent(),
                Value<String?> habitat = const Value.absent(),
                Value<String?> versionGroup = const Value.absent(),
                Value<int> detailSynced = const Value.absent(),
                Value<String?> contentHash = const Value.absent(),
              }) => PokemonCompanion.insert(
                id: id,
                name: name,
                speciesId: speciesId,
                pokedexNumber: pokedexNumber,
                generationId: generationId,
                generationName: generationName,
                updatedAt: updatedAt,
                displayNameEs: displayNameEs,
                displayNameEn: displayNameEn,
                isDefault: isDefault,
                isLegendary: isLegendary,
                isMythical: isMythical,
                height: height,
                weight: weight,
                baseExperience: baseExperience,
                totalStats: totalStats,
                typesJson: typesJson,
                statsJson: statsJson,
                abilitiesJson: abilitiesJson,
                movesJson: movesJson,
                evolutionJson: evolutionJson,
                variantsJson: variantsJson,
                eggGroupsJson: eggGroupsJson,
                genusEs: genusEs,
                genusEn: genusEn,
                flavorTextEs: flavorTextEs,
                flavorTextEn: flavorTextEn,
                habitat: habitat,
                versionGroup: versionGroup,
                detailSynced: detailSynced,
                contentHash: contentHash,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PokemonTable, PokemonData>(table),
                  $$PokemonTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                pokemonTypeRefs = false,
                favoriteRefs = false,
                pokemonStatRefs = false,
                pokemonAbilityTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (pokemonTypeRefs) db.pokemonType,
                    if (favoriteRefs) db.favorite,
                    if (pokemonStatRefs) db.pokemonStat,
                    if (pokemonAbilityTableRefs) db.pokemonAbilityTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (pokemonTypeRefs)
                        await $_getPrefetchedDataByColumns<
                          PokemonData,
                          $PokemonTable,
                          PokemonTypeData,
                          $PokemonTypeTable
                        >(
                          currentTable: table,
                          referencedTable: $$PokemonTableReferences
                              ._pokemonTypeRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PokemonTableReferences(
                                db,
                                table,
                                p0,
                              ).pokemonTypeRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pokemon_id',
                          typedResults: items,
                        ),
                      if (favoriteRefs)
                        await $_getPrefetchedDataByColumns<
                          PokemonData,
                          $PokemonTable,
                          FavoriteData,
                          $FavoriteTable
                        >(
                          currentTable: table,
                          referencedTable: $$PokemonTableReferences
                              ._favoriteRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PokemonTableReferences(
                                db,
                                table,
                                p0,
                              ).favoriteRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pokemon_id',
                          typedResults: items,
                        ),
                      if (pokemonStatRefs)
                        await $_getPrefetchedDataByColumns<
                          PokemonData,
                          $PokemonTable,
                          PokemonStatData,
                          $PokemonStatTable
                        >(
                          currentTable: table,
                          referencedTable: $$PokemonTableReferences
                              ._pokemonStatRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PokemonTableReferences(
                                db,
                                table,
                                p0,
                              ).pokemonStatRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pokemon_id',
                          typedResults: items,
                        ),
                      if (pokemonAbilityTableRefs)
                        await $_getPrefetchedDataByColumns<
                          PokemonData,
                          $PokemonTable,
                          PokemonAbilityRow,
                          $PokemonAbilityTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$PokemonTableReferences
                              ._pokemonAbilityTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PokemonTableReferences(
                                db,
                                table,
                                p0,
                              ).pokemonAbilityTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pokemon_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PokemonTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PokemonTable,
      PokemonData,
      $$PokemonTableFilterComposer,
      $$PokemonTableOrderingComposer,
      $$PokemonTableAnnotationComposer,
      $$PokemonTableCreateCompanionBuilder,
      $$PokemonTableUpdateCompanionBuilder,
      (PokemonData, $$PokemonTableReferences),
      PokemonData,
      PrefetchHooks Function({
        bool pokemonTypeRefs,
        bool favoriteRefs,
        bool pokemonStatRefs,
        bool pokemonAbilityTableRefs,
      })
    >;
typedef $$TypeTableTableCreateCompanionBuilder = TypeTableCompanion Function({
  Value<int> id,
  required String name,
});
typedef $$TypeTableTableUpdateCompanionBuilder = TypeTableCompanion Function({
  Value<int> id,
  Value<String> name,
});

final class $$TypeTableTableReferences
    extends BaseReferences<_$AppDatabase, $TypeTableTable, TypeData> {
  $$TypeTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PokemonTypeTable, List<PokemonTypeData>>
  _pokemonTypeRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pokemonType,
    aliasName: 'type__id__pokemon_type__type_id',
  );

  $$PokemonTypeTableProcessedTableManager get pokemonTypeRefs {
    final manager = $$PokemonTypeTableTableManager(
      $_db,
      $_db.pokemonType,
    ).filter((f) => f.typeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_pokemonTypeRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TypeTableTableFilterComposer
    extends Composer<_$AppDatabase, $TypeTableTable> {
  $$TypeTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> pokemonTypeRefs(
    Expression<bool> Function($$PokemonTypeTableFilterComposer f) f,
  ) {
    final $$PokemonTypeTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pokemonType,
      getReferencedColumn: (t) => t.typeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTypeTableFilterComposer(
            $db: $db,
            $table: $db.pokemonType,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TypeTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TypeTableTable> {
  $$TypeTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TypeTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TypeTableTable> {
  $$TypeTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  Expression<T> pokemonTypeRefs<T extends Object>(
    Expression<T> Function($$PokemonTypeTableAnnotationComposer a) f,
  ) {
    final $$PokemonTypeTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pokemonType,
      getReferencedColumn: (t) => t.typeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTypeTableAnnotationComposer(
            $db: $db,
            $table: $db.pokemonType,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TypeTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TypeTableTable,
          TypeData,
          $$TypeTableTableFilterComposer,
          $$TypeTableTableOrderingComposer,
          $$TypeTableTableAnnotationComposer,
          $$TypeTableTableCreateCompanionBuilder,
          $$TypeTableTableUpdateCompanionBuilder,
          (TypeData, $$TypeTableTableReferences),
          TypeData,
          PrefetchHooks Function({bool pokemonTypeRefs})
        > {
  $$TypeTableTableTableManager(_$AppDatabase db, $TypeTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TypeTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TypeTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TypeTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
          }) => TypeTableCompanion(id: id, name: name),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
          }) => TypeTableCompanion.insert(id: id, name: name),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TypeTableTable, TypeData>(table),
                  $$TypeTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pokemonTypeRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (pokemonTypeRefs) db.pokemonType],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pokemonTypeRefs)
                    await $_getPrefetchedDataByColumns<
                      TypeData,
                      $TypeTableTable,
                      PokemonTypeData,
                      $PokemonTypeTable
                    >(
                      currentTable: table,
                      referencedTable: $$TypeTableTableReferences
                          ._pokemonTypeRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TypeTableTableReferences(
                            db,
                            table,
                            p0,
                          ).pokemonTypeRefs,
                      currentColumn: 'id',
                      referencedColumn: 'type_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TypeTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TypeTableTable,
      TypeData,
      $$TypeTableTableFilterComposer,
      $$TypeTableTableOrderingComposer,
      $$TypeTableTableAnnotationComposer,
      $$TypeTableTableCreateCompanionBuilder,
      $$TypeTableTableUpdateCompanionBuilder,
      (TypeData, $$TypeTableTableReferences),
      TypeData,
      PrefetchHooks Function({bool pokemonTypeRefs})
    >;
typedef $$PokemonTypeTableCreateCompanionBuilder =
    PokemonTypeCompanion Function({
      required int pokemonId,
      required int typeId,
      required int slot,
      Value<int> rowid,
    });
typedef $$PokemonTypeTableUpdateCompanionBuilder =
    PokemonTypeCompanion Function({
      Value<int> pokemonId,
      Value<int> typeId,
      Value<int> slot,
      Value<int> rowid,
    });

final class $$PokemonTypeTableReferences
    extends BaseReferences<_$AppDatabase, $PokemonTypeTable, PokemonTypeData> {
  $$PokemonTypeTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PokemonTable _pokemonIdTable(_$AppDatabase db) =>
      db.pokemon.createAlias('pokemon_type__pokemon_id__pokemon__id');

  $$PokemonTableProcessedTableManager get pokemonId {
    final $_column = $_itemColumn<int>('pokemon_id')!;

    final manager = $$PokemonTableTableManager(
      $_db,
      $_db.pokemon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pokemonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TypeTableTable _typeIdTable(_$AppDatabase db) =>
      db.typeTable.createAlias('pokemon_type__type_id__type__id');

  $$TypeTableTableProcessedTableManager get typeId {
    final $_column = $_itemColumn<int>('type_id')!;

    final manager = $$TypeTableTableTableManager(
      $_db,
      $_db.typeTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_typeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PokemonTypeTableFilterComposer
    extends Composer<_$AppDatabase, $PokemonTypeTable> {
  $$PokemonTypeTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnFilters(column),
  );

  $$PokemonTableFilterComposer get pokemonId {
    final $$PokemonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pokemonId,
      referencedTable: $db.pokemon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTableFilterComposer(
            $db: $db,
            $table: $db.pokemon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TypeTableTableFilterComposer get typeId {
    final $$TypeTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.typeId,
      referencedTable: $db.typeTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TypeTableTableFilterComposer(
            $db: $db,
            $table: $db.typeTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PokemonTypeTableOrderingComposer
    extends Composer<_$AppDatabase, $PokemonTypeTable> {
  $$PokemonTypeTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  $$PokemonTableOrderingComposer get pokemonId {
    final $$PokemonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pokemonId,
      referencedTable: $db.pokemon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTableOrderingComposer(
            $db: $db,
            $table: $db.pokemon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TypeTableTableOrderingComposer get typeId {
    final $$TypeTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.typeId,
      referencedTable: $db.typeTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TypeTableTableOrderingComposer(
            $db: $db,
            $table: $db.typeTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PokemonTypeTableAnnotationComposer
    extends Composer<_$AppDatabase, $PokemonTypeTable> {
  $$PokemonTypeTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  $$PokemonTableAnnotationComposer get pokemonId {
    final $$PokemonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pokemonId,
      referencedTable: $db.pokemon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTableAnnotationComposer(
            $db: $db,
            $table: $db.pokemon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TypeTableTableAnnotationComposer get typeId {
    final $$TypeTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.typeId,
      referencedTable: $db.typeTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TypeTableTableAnnotationComposer(
            $db: $db,
            $table: $db.typeTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PokemonTypeTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PokemonTypeTable,
          PokemonTypeData,
          $$PokemonTypeTableFilterComposer,
          $$PokemonTypeTableOrderingComposer,
          $$PokemonTypeTableAnnotationComposer,
          $$PokemonTypeTableCreateCompanionBuilder,
          $$PokemonTypeTableUpdateCompanionBuilder,
          (PokemonTypeData, $$PokemonTypeTableReferences),
          PokemonTypeData,
          PrefetchHooks Function({bool pokemonId, bool typeId})
        > {
  $$PokemonTypeTableTableManager(_$AppDatabase db, $PokemonTypeTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PokemonTypeTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PokemonTypeTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PokemonTypeTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> pokemonId = const Value.absent(),
                Value<int> typeId = const Value.absent(),
                Value<int> slot = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PokemonTypeCompanion(
                pokemonId: pokemonId,
                typeId: typeId,
                slot: slot,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int pokemonId,
                required int typeId,
                required int slot,
                Value<int> rowid = const Value.absent(),
              }) => PokemonTypeCompanion.insert(
                pokemonId: pokemonId,
                typeId: typeId,
                slot: slot,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PokemonTypeTable, PokemonTypeData>(table),
                  $$PokemonTypeTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pokemonId = false, typeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pokemonId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.pokemonId,
                        referencedTable: $$PokemonTypeTableReferences
                            ._pokemonIdTable(db),
                        referencedColumn: $$PokemonTypeTableReferences
                            ._pokemonIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (typeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.typeId,
                        referencedTable: $$PokemonTypeTableReferences
                            ._typeIdTable(db),
                        referencedColumn: $$PokemonTypeTableReferences
                            ._typeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PokemonTypeTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PokemonTypeTable,
      PokemonTypeData,
      $$PokemonTypeTableFilterComposer,
      $$PokemonTypeTableOrderingComposer,
      $$PokemonTypeTableAnnotationComposer,
      $$PokemonTypeTableCreateCompanionBuilder,
      $$PokemonTypeTableUpdateCompanionBuilder,
      (PokemonTypeData, $$PokemonTypeTableReferences),
      PokemonTypeData,
      PrefetchHooks Function({bool pokemonId, bool typeId})
    >;
typedef $$FavoriteTableCreateCompanionBuilder = FavoriteCompanion Function({
  Value<int> pokemonId,
  required int createdAt,
});
typedef $$FavoriteTableUpdateCompanionBuilder = FavoriteCompanion Function({
  Value<int> pokemonId,
  Value<int> createdAt,
});

final class $$FavoriteTableReferences
    extends BaseReferences<_$AppDatabase, $FavoriteTable, FavoriteData> {
  $$FavoriteTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PokemonTable _pokemonIdTable(_$AppDatabase db) =>
      db.pokemon.createAlias('favorite__pokemon_id__pokemon__id');

  $$PokemonTableProcessedTableManager get pokemonId {
    final $_column = $_itemColumn<int>('pokemon_id')!;

    final manager = $$PokemonTableTableManager(
      $_db,
      $_db.pokemon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pokemonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FavoriteTableFilterComposer
    extends Composer<_$AppDatabase, $FavoriteTable> {
  $$FavoriteTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PokemonTableFilterComposer get pokemonId {
    final $$PokemonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pokemonId,
      referencedTable: $db.pokemon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTableFilterComposer(
            $db: $db,
            $table: $db.pokemon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavoriteTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoriteTable> {
  $$FavoriteTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PokemonTableOrderingComposer get pokemonId {
    final $$PokemonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pokemonId,
      referencedTable: $db.pokemon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTableOrderingComposer(
            $db: $db,
            $table: $db.pokemon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavoriteTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoriteTable> {
  $$FavoriteTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PokemonTableAnnotationComposer get pokemonId {
    final $$PokemonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pokemonId,
      referencedTable: $db.pokemon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTableAnnotationComposer(
            $db: $db,
            $table: $db.pokemon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavoriteTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoriteTable,
          FavoriteData,
          $$FavoriteTableFilterComposer,
          $$FavoriteTableOrderingComposer,
          $$FavoriteTableAnnotationComposer,
          $$FavoriteTableCreateCompanionBuilder,
          $$FavoriteTableUpdateCompanionBuilder,
          (FavoriteData, $$FavoriteTableReferences),
          FavoriteData,
          PrefetchHooks Function({bool pokemonId})
        > {
  $$FavoriteTableTableManager(_$AppDatabase db, $FavoriteTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoriteTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoriteTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoriteTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> pokemonId = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
          }) => FavoriteCompanion(pokemonId: pokemonId, createdAt: createdAt),
          createCompanionCallback:
              ({
                Value<int> pokemonId = const Value.absent(),
                required int createdAt,
              }) => FavoriteCompanion.insert(
                pokemonId: pokemonId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FavoriteTable, FavoriteData>(table),
                  $$FavoriteTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pokemonId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pokemonId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.pokemonId,
                        referencedTable: $$FavoriteTableReferences
                            ._pokemonIdTable(db),
                        referencedColumn: $$FavoriteTableReferences
                            ._pokemonIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FavoriteTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoriteTable,
      FavoriteData,
      $$FavoriteTableFilterComposer,
      $$FavoriteTableOrderingComposer,
      $$FavoriteTableAnnotationComposer,
      $$FavoriteTableCreateCompanionBuilder,
      $$FavoriteTableUpdateCompanionBuilder,
      (FavoriteData, $$FavoriteTableReferences),
      FavoriteData,
      PrefetchHooks Function({bool pokemonId})
    >;
typedef $$SyncStateTableCreateCompanionBuilder = SyncStateCompanion Function({
  required String resource,
  Value<int?> lastSyncedAt,
  Value<String?> status,
  Value<String?> nextPage,
  Value<String?> message,
  Value<int> rowid,
});
typedef $$SyncStateTableUpdateCompanionBuilder = SyncStateCompanion Function({
  Value<String> resource,
  Value<int?> lastSyncedAt,
  Value<String?> status,
  Value<String?> nextPage,
  Value<String?> message,
  Value<int> rowid,
});

class $$SyncStateTableFilterComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get resource => $composableBuilder(
    column: $table.resource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextPage => $composableBuilder(
    column: $table.nextPage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncStateTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get resource => $composableBuilder(
    column: $table.resource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextPage => $composableBuilder(
    column: $table.nextPage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncStateTable> {
  $$SyncStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get resource =>
      $composableBuilder(column: $table.resource, builder: (column) => column);

  GeneratedColumn<int> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get nextPage =>
      $composableBuilder(column: $table.nextPage, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);
}

class $$SyncStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncStateTable,
          SyncStateData,
          $$SyncStateTableFilterComposer,
          $$SyncStateTableOrderingComposer,
          $$SyncStateTableAnnotationComposer,
          $$SyncStateTableCreateCompanionBuilder,
          $$SyncStateTableUpdateCompanionBuilder,
          (
            SyncStateData,
            BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateData>,
          ),
          SyncStateData,
          PrefetchHooks Function()
        > {
  $$SyncStateTableTableManager(_$AppDatabase db, $SyncStateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncStateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> resource = const Value.absent(),
                Value<int?> lastSyncedAt = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<String?> nextPage = const Value.absent(),
                Value<String?> message = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStateCompanion(
                resource: resource,
                lastSyncedAt: lastSyncedAt,
                status: status,
                nextPage: nextPage,
                message: message,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String resource,
                Value<int?> lastSyncedAt = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<String?> nextPage = const Value.absent(),
                Value<String?> message = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStateCompanion.insert(
                resource: resource,
                lastSyncedAt: lastSyncedAt,
                status: status,
                nextPage: nextPage,
                message: message,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncStateTable, SyncStateData>(table),
                  BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncStateTable,
      SyncStateData,
      $$SyncStateTableFilterComposer,
      $$SyncStateTableOrderingComposer,
      $$SyncStateTableAnnotationComposer,
      $$SyncStateTableCreateCompanionBuilder,
      $$SyncStateTableUpdateCompanionBuilder,
      (
        SyncStateData,
        BaseReferences<_$AppDatabase, $SyncStateTable, SyncStateData>,
      ),
      SyncStateData,
      PrefetchHooks Function()
    >;
typedef $$PokemonStatTableCreateCompanionBuilder =
    PokemonStatCompanion Function({
      required int pokemonId,
      required String stat,
      required int baseStat,
      Value<int> rowid,
    });
typedef $$PokemonStatTableUpdateCompanionBuilder =
    PokemonStatCompanion Function({
      Value<int> pokemonId,
      Value<String> stat,
      Value<int> baseStat,
      Value<int> rowid,
    });

final class $$PokemonStatTableReferences
    extends BaseReferences<_$AppDatabase, $PokemonStatTable, PokemonStatData> {
  $$PokemonStatTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PokemonTable _pokemonIdTable(_$AppDatabase db) =>
      db.pokemon.createAlias('pokemon_stat__pokemon_id__pokemon__id');

  $$PokemonTableProcessedTableManager get pokemonId {
    final $_column = $_itemColumn<int>('pokemon_id')!;

    final manager = $$PokemonTableTableManager(
      $_db,
      $_db.pokemon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pokemonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PokemonStatTableFilterComposer
    extends Composer<_$AppDatabase, $PokemonStatTable> {
  $$PokemonStatTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get stat => $composableBuilder(
    column: $table.stat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseStat => $composableBuilder(
    column: $table.baseStat,
    builder: (column) => ColumnFilters(column),
  );

  $$PokemonTableFilterComposer get pokemonId {
    final $$PokemonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pokemonId,
      referencedTable: $db.pokemon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTableFilterComposer(
            $db: $db,
            $table: $db.pokemon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PokemonStatTableOrderingComposer
    extends Composer<_$AppDatabase, $PokemonStatTable> {
  $$PokemonStatTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get stat => $composableBuilder(
    column: $table.stat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseStat => $composableBuilder(
    column: $table.baseStat,
    builder: (column) => ColumnOrderings(column),
  );

  $$PokemonTableOrderingComposer get pokemonId {
    final $$PokemonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pokemonId,
      referencedTable: $db.pokemon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTableOrderingComposer(
            $db: $db,
            $table: $db.pokemon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PokemonStatTableAnnotationComposer
    extends Composer<_$AppDatabase, $PokemonStatTable> {
  $$PokemonStatTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get stat =>
      $composableBuilder(column: $table.stat, builder: (column) => column);

  GeneratedColumn<int> get baseStat =>
      $composableBuilder(column: $table.baseStat, builder: (column) => column);

  $$PokemonTableAnnotationComposer get pokemonId {
    final $$PokemonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pokemonId,
      referencedTable: $db.pokemon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTableAnnotationComposer(
            $db: $db,
            $table: $db.pokemon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PokemonStatTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PokemonStatTable,
          PokemonStatData,
          $$PokemonStatTableFilterComposer,
          $$PokemonStatTableOrderingComposer,
          $$PokemonStatTableAnnotationComposer,
          $$PokemonStatTableCreateCompanionBuilder,
          $$PokemonStatTableUpdateCompanionBuilder,
          (PokemonStatData, $$PokemonStatTableReferences),
          PokemonStatData,
          PrefetchHooks Function({bool pokemonId})
        > {
  $$PokemonStatTableTableManager(_$AppDatabase db, $PokemonStatTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PokemonStatTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PokemonStatTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PokemonStatTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> pokemonId = const Value.absent(),
                Value<String> stat = const Value.absent(),
                Value<int> baseStat = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PokemonStatCompanion(
                pokemonId: pokemonId,
                stat: stat,
                baseStat: baseStat,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int pokemonId,
                required String stat,
                required int baseStat,
                Value<int> rowid = const Value.absent(),
              }) => PokemonStatCompanion.insert(
                pokemonId: pokemonId,
                stat: stat,
                baseStat: baseStat,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PokemonStatTable, PokemonStatData>(table),
                  $$PokemonStatTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pokemonId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pokemonId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.pokemonId,
                        referencedTable: $$PokemonStatTableReferences
                            ._pokemonIdTable(db),
                        referencedColumn: $$PokemonStatTableReferences
                            ._pokemonIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PokemonStatTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PokemonStatTable,
      PokemonStatData,
      $$PokemonStatTableFilterComposer,
      $$PokemonStatTableOrderingComposer,
      $$PokemonStatTableAnnotationComposer,
      $$PokemonStatTableCreateCompanionBuilder,
      $$PokemonStatTableUpdateCompanionBuilder,
      (PokemonStatData, $$PokemonStatTableReferences),
      PokemonStatData,
      PrefetchHooks Function({bool pokemonId})
    >;
typedef $$TypeEfficacyTableCreateCompanionBuilder =
    TypeEfficacyCompanion Function({
      required String damageType,
      required String targetType,
      required int factor,
      Value<int> rowid,
    });
typedef $$TypeEfficacyTableUpdateCompanionBuilder =
    TypeEfficacyCompanion Function({
      Value<String> damageType,
      Value<String> targetType,
      Value<int> factor,
      Value<int> rowid,
    });

class $$TypeEfficacyTableFilterComposer
    extends Composer<_$AppDatabase, $TypeEfficacyTable> {
  $$TypeEfficacyTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get damageType => $composableBuilder(
    column: $table.damageType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get factor => $composableBuilder(
    column: $table.factor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TypeEfficacyTableOrderingComposer
    extends Composer<_$AppDatabase, $TypeEfficacyTable> {
  $$TypeEfficacyTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get damageType => $composableBuilder(
    column: $table.damageType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get factor => $composableBuilder(
    column: $table.factor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TypeEfficacyTableAnnotationComposer
    extends Composer<_$AppDatabase, $TypeEfficacyTable> {
  $$TypeEfficacyTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get damageType => $composableBuilder(
    column: $table.damageType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get factor =>
      $composableBuilder(column: $table.factor, builder: (column) => column);
}

class $$TypeEfficacyTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TypeEfficacyTable,
          TypeEfficacyData,
          $$TypeEfficacyTableFilterComposer,
          $$TypeEfficacyTableOrderingComposer,
          $$TypeEfficacyTableAnnotationComposer,
          $$TypeEfficacyTableCreateCompanionBuilder,
          $$TypeEfficacyTableUpdateCompanionBuilder,
          (
            TypeEfficacyData,
            BaseReferences<_$AppDatabase, $TypeEfficacyTable, TypeEfficacyData>,
          ),
          TypeEfficacyData,
          PrefetchHooks Function()
        > {
  $$TypeEfficacyTableTableManager(_$AppDatabase db, $TypeEfficacyTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TypeEfficacyTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TypeEfficacyTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TypeEfficacyTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> damageType = const Value.absent(),
                Value<String> targetType = const Value.absent(),
                Value<int> factor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TypeEfficacyCompanion(
                damageType: damageType,
                targetType: targetType,
                factor: factor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String damageType,
                required String targetType,
                required int factor,
                Value<int> rowid = const Value.absent(),
              }) => TypeEfficacyCompanion.insert(
                damageType: damageType,
                targetType: targetType,
                factor: factor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TypeEfficacyTable, TypeEfficacyData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TypeEfficacyTable,
                    TypeEfficacyData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TypeEfficacyTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TypeEfficacyTable,
      TypeEfficacyData,
      $$TypeEfficacyTableFilterComposer,
      $$TypeEfficacyTableOrderingComposer,
      $$TypeEfficacyTableAnnotationComposer,
      $$TypeEfficacyTableCreateCompanionBuilder,
      $$TypeEfficacyTableUpdateCompanionBuilder,
      (
        TypeEfficacyData,
        BaseReferences<_$AppDatabase, $TypeEfficacyTable, TypeEfficacyData>,
      ),
      TypeEfficacyData,
      PrefetchHooks Function()
    >;
typedef $$TriviaResultTableCreateCompanionBuilder =
    TriviaResultCompanion Function({
      Value<int> id,
      required int score,
      required int correctAnswers,
      required int totalQuestions,
      Value<int> durationMs,
      Value<int> bestStreak,
      required int playedAt,
    });
typedef $$TriviaResultTableUpdateCompanionBuilder =
    TriviaResultCompanion Function({
      Value<int> id,
      Value<int> score,
      Value<int> correctAnswers,
      Value<int> totalQuestions,
      Value<int> durationMs,
      Value<int> bestStreak,
      Value<int> playedAt,
    });

final class $$TriviaResultTableReferences
    extends
        BaseReferences<_$AppDatabase, $TriviaResultTable, TriviaResultData> {
  $$TriviaResultTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TriviaAnswerTable, List<TriviaAnswerData>>
  _triviaAnswerRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.triviaAnswer,
    aliasName: 'trivia_result__id__trivia_answer__result_id',
  );

  $$TriviaAnswerTableProcessedTableManager get triviaAnswerRefs {
    final manager = $$TriviaAnswerTableTableManager(
      $_db,
      $_db.triviaAnswer,
    ).filter((f) => f.resultId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_triviaAnswerRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TriviaResultTableFilterComposer
    extends Composer<_$AppDatabase, $TriviaResultTable> {
  $$TriviaResultTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get correctAnswers => $composableBuilder(
    column: $table.correctAnswers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalQuestions => $composableBuilder(
    column: $table.totalQuestions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bestStreak => $composableBuilder(
    column: $table.bestStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get playedAt => $composableBuilder(
    column: $table.playedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> triviaAnswerRefs(
    Expression<bool> Function($$TriviaAnswerTableFilterComposer f) f,
  ) {
    final $$TriviaAnswerTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.triviaAnswer,
      getReferencedColumn: (t) => t.resultId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TriviaAnswerTableFilterComposer(
            $db: $db,
            $table: $db.triviaAnswer,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TriviaResultTableOrderingComposer
    extends Composer<_$AppDatabase, $TriviaResultTable> {
  $$TriviaResultTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get correctAnswers => $composableBuilder(
    column: $table.correctAnswers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalQuestions => $composableBuilder(
    column: $table.totalQuestions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bestStreak => $composableBuilder(
    column: $table.bestStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get playedAt => $composableBuilder(
    column: $table.playedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TriviaResultTableAnnotationComposer
    extends Composer<_$AppDatabase, $TriviaResultTable> {
  $$TriviaResultTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<int> get correctAnswers => $composableBuilder(
    column: $table.correctAnswers,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalQuestions => $composableBuilder(
    column: $table.totalQuestions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bestStreak => $composableBuilder(
    column: $table.bestStreak,
    builder: (column) => column,
  );

  GeneratedColumn<int> get playedAt =>
      $composableBuilder(column: $table.playedAt, builder: (column) => column);

  Expression<T> triviaAnswerRefs<T extends Object>(
    Expression<T> Function($$TriviaAnswerTableAnnotationComposer a) f,
  ) {
    final $$TriviaAnswerTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.triviaAnswer,
      getReferencedColumn: (t) => t.resultId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TriviaAnswerTableAnnotationComposer(
            $db: $db,
            $table: $db.triviaAnswer,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TriviaResultTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TriviaResultTable,
          TriviaResultData,
          $$TriviaResultTableFilterComposer,
          $$TriviaResultTableOrderingComposer,
          $$TriviaResultTableAnnotationComposer,
          $$TriviaResultTableCreateCompanionBuilder,
          $$TriviaResultTableUpdateCompanionBuilder,
          (TriviaResultData, $$TriviaResultTableReferences),
          TriviaResultData,
          PrefetchHooks Function({bool triviaAnswerRefs})
        > {
  $$TriviaResultTableTableManager(_$AppDatabase db, $TriviaResultTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TriviaResultTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TriviaResultTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TriviaResultTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> score = const Value.absent(),
                Value<int> correctAnswers = const Value.absent(),
                Value<int> totalQuestions = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<int> bestStreak = const Value.absent(),
                Value<int> playedAt = const Value.absent(),
              }) => TriviaResultCompanion(
                id: id,
                score: score,
                correctAnswers: correctAnswers,
                totalQuestions: totalQuestions,
                durationMs: durationMs,
                bestStreak: bestStreak,
                playedAt: playedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int score,
                required int correctAnswers,
                required int totalQuestions,
                Value<int> durationMs = const Value.absent(),
                Value<int> bestStreak = const Value.absent(),
                required int playedAt,
              }) => TriviaResultCompanion.insert(
                id: id,
                score: score,
                correctAnswers: correctAnswers,
                totalQuestions: totalQuestions,
                durationMs: durationMs,
                bestStreak: bestStreak,
                playedAt: playedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TriviaResultTable, TriviaResultData>(table),
                  $$TriviaResultTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({triviaAnswerRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (triviaAnswerRefs) db.triviaAnswer],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (triviaAnswerRefs)
                    await $_getPrefetchedDataByColumns<
                      TriviaResultData,
                      $TriviaResultTable,
                      TriviaAnswerData,
                      $TriviaAnswerTable
                    >(
                      currentTable: table,
                      referencedTable: $$TriviaResultTableReferences
                          ._triviaAnswerRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TriviaResultTableReferences(
                            db,
                            table,
                            p0,
                          ).triviaAnswerRefs,
                      currentColumn: 'id',
                      referencedColumn: 'result_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TriviaResultTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TriviaResultTable,
      TriviaResultData,
      $$TriviaResultTableFilterComposer,
      $$TriviaResultTableOrderingComposer,
      $$TriviaResultTableAnnotationComposer,
      $$TriviaResultTableCreateCompanionBuilder,
      $$TriviaResultTableUpdateCompanionBuilder,
      (TriviaResultData, $$TriviaResultTableReferences),
      TriviaResultData,
      PrefetchHooks Function({bool triviaAnswerRefs})
    >;
typedef $$TriviaAnswerTableCreateCompanionBuilder =
    TriviaAnswerCompanion Function({
      Value<int> id,
      required int resultId,
      Value<int?> pokemonId,
      required bool correct,
      required int answeredAt,
    });
typedef $$TriviaAnswerTableUpdateCompanionBuilder =
    TriviaAnswerCompanion Function({
      Value<int> id,
      Value<int> resultId,
      Value<int?> pokemonId,
      Value<bool> correct,
      Value<int> answeredAt,
    });

final class $$TriviaAnswerTableReferences
    extends
        BaseReferences<_$AppDatabase, $TriviaAnswerTable, TriviaAnswerData> {
  $$TriviaAnswerTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TriviaResultTable _resultIdTable(_$AppDatabase db) => db.triviaResult
      .createAlias('trivia_answer__result_id__trivia_result__id');

  $$TriviaResultTableProcessedTableManager get resultId {
    final $_column = $_itemColumn<int>('result_id')!;

    final manager = $$TriviaResultTableTableManager(
      $_db,
      $_db.triviaResult,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_resultIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TriviaAnswerTableFilterComposer
    extends Composer<_$AppDatabase, $TriviaAnswerTable> {
  $$TriviaAnswerTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pokemonId => $composableBuilder(
    column: $table.pokemonId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get correct => $composableBuilder(
    column: $table.correct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TriviaResultTableFilterComposer get resultId {
    final $$TriviaResultTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resultId,
      referencedTable: $db.triviaResult,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TriviaResultTableFilterComposer(
            $db: $db,
            $table: $db.triviaResult,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TriviaAnswerTableOrderingComposer
    extends Composer<_$AppDatabase, $TriviaAnswerTable> {
  $$TriviaAnswerTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pokemonId => $composableBuilder(
    column: $table.pokemonId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get correct => $composableBuilder(
    column: $table.correct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TriviaResultTableOrderingComposer get resultId {
    final $$TriviaResultTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resultId,
      referencedTable: $db.triviaResult,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TriviaResultTableOrderingComposer(
            $db: $db,
            $table: $db.triviaResult,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TriviaAnswerTableAnnotationComposer
    extends Composer<_$AppDatabase, $TriviaAnswerTable> {
  $$TriviaAnswerTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get pokemonId =>
      $composableBuilder(column: $table.pokemonId, builder: (column) => column);

  GeneratedColumn<bool> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => column);

  GeneratedColumn<int> get answeredAt => $composableBuilder(
    column: $table.answeredAt,
    builder: (column) => column,
  );

  $$TriviaResultTableAnnotationComposer get resultId {
    final $$TriviaResultTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.resultId,
      referencedTable: $db.triviaResult,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TriviaResultTableAnnotationComposer(
            $db: $db,
            $table: $db.triviaResult,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TriviaAnswerTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TriviaAnswerTable,
          TriviaAnswerData,
          $$TriviaAnswerTableFilterComposer,
          $$TriviaAnswerTableOrderingComposer,
          $$TriviaAnswerTableAnnotationComposer,
          $$TriviaAnswerTableCreateCompanionBuilder,
          $$TriviaAnswerTableUpdateCompanionBuilder,
          (TriviaAnswerData, $$TriviaAnswerTableReferences),
          TriviaAnswerData,
          PrefetchHooks Function({bool resultId})
        > {
  $$TriviaAnswerTableTableManager(_$AppDatabase db, $TriviaAnswerTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TriviaAnswerTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TriviaAnswerTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TriviaAnswerTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> resultId = const Value.absent(),
                Value<int?> pokemonId = const Value.absent(),
                Value<bool> correct = const Value.absent(),
                Value<int> answeredAt = const Value.absent(),
              }) => TriviaAnswerCompanion(
                id: id,
                resultId: resultId,
                pokemonId: pokemonId,
                correct: correct,
                answeredAt: answeredAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int resultId,
                Value<int?> pokemonId = const Value.absent(),
                required bool correct,
                required int answeredAt,
              }) => TriviaAnswerCompanion.insert(
                id: id,
                resultId: resultId,
                pokemonId: pokemonId,
                correct: correct,
                answeredAt: answeredAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TriviaAnswerTable, TriviaAnswerData>(table),
                  $$TriviaAnswerTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({resultId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (resultId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.resultId,
                        referencedTable: $$TriviaAnswerTableReferences
                            ._resultIdTable(db),
                        referencedColumn: $$TriviaAnswerTableReferences
                            ._resultIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TriviaAnswerTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TriviaAnswerTable,
      TriviaAnswerData,
      $$TriviaAnswerTableFilterComposer,
      $$TriviaAnswerTableOrderingComposer,
      $$TriviaAnswerTableAnnotationComposer,
      $$TriviaAnswerTableCreateCompanionBuilder,
      $$TriviaAnswerTableUpdateCompanionBuilder,
      (TriviaAnswerData, $$TriviaAnswerTableReferences),
      TriviaAnswerData,
      PrefetchHooks Function({bool resultId})
    >;
typedef $$AchievementTableCreateCompanionBuilder =
    AchievementCompanion Function({
      required String code,
      required int unlockedAt,
      Value<int> rowid,
    });
typedef $$AchievementTableUpdateCompanionBuilder =
    AchievementCompanion Function({
      Value<String> code,
      Value<int> unlockedAt,
      Value<int> rowid,
    });

class $$AchievementTableFilterComposer
    extends Composer<_$AppDatabase, $AchievementTable> {
  $$AchievementTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AchievementTableOrderingComposer
    extends Composer<_$AppDatabase, $AchievementTable> {
  $$AchievementTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AchievementTableAnnotationComposer
    extends Composer<_$AppDatabase, $AchievementTable> {
  $$AchievementTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<int> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => column,
  );
}

class $$AchievementTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AchievementTable,
          AchievementData,
          $$AchievementTableFilterComposer,
          $$AchievementTableOrderingComposer,
          $$AchievementTableAnnotationComposer,
          $$AchievementTableCreateCompanionBuilder,
          $$AchievementTableUpdateCompanionBuilder,
          (
            AchievementData,
            BaseReferences<_$AppDatabase, $AchievementTable, AchievementData>,
          ),
          AchievementData,
          PrefetchHooks Function()
        > {
  $$AchievementTableTableManager(_$AppDatabase db, $AchievementTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AchievementTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AchievementTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AchievementTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> code = const Value.absent(),
                Value<int> unlockedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AchievementCompanion(
                code: code,
                unlockedAt: unlockedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String code,
                required int unlockedAt,
                Value<int> rowid = const Value.absent(),
              }) => AchievementCompanion.insert(
                code: code,
                unlockedAt: unlockedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AchievementTable, AchievementData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AchievementTable,
                    AchievementData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AchievementTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AchievementTable,
      AchievementData,
      $$AchievementTableFilterComposer,
      $$AchievementTableOrderingComposer,
      $$AchievementTableAnnotationComposer,
      $$AchievementTableCreateCompanionBuilder,
      $$AchievementTableUpdateCompanionBuilder,
      (
        AchievementData,
        BaseReferences<_$AppDatabase, $AchievementTable, AchievementData>,
      ),
      AchievementData,
      PrefetchHooks Function()
    >;
typedef $$PokemonAbilityTableTableCreateCompanionBuilder =
    PokemonAbilityTableCompanion Function({
      required int pokemonId,
      required String abilityName,
      Value<String> nameEs,
      Value<String> nameEn,
      Value<int> isHidden,
      Value<int> slot,
      Value<int> rowid,
    });
typedef $$PokemonAbilityTableTableUpdateCompanionBuilder =
    PokemonAbilityTableCompanion Function({
      Value<int> pokemonId,
      Value<String> abilityName,
      Value<String> nameEs,
      Value<String> nameEn,
      Value<int> isHidden,
      Value<int> slot,
      Value<int> rowid,
    });

final class $$PokemonAbilityTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PokemonAbilityTableTable,
          PokemonAbilityRow
        > {
  $$PokemonAbilityTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PokemonTable _pokemonIdTable(_$AppDatabase db) =>
      db.pokemon.createAlias('pokemon_ability__pokemon_id__pokemon__id');

  $$PokemonTableProcessedTableManager get pokemonId {
    final $_column = $_itemColumn<int>('pokemon_id')!;

    final manager = $$PokemonTableTableManager(
      $_db,
      $_db.pokemon,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pokemonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PokemonAbilityTableTableFilterComposer
    extends Composer<_$AppDatabase, $PokemonAbilityTableTable> {
  $$PokemonAbilityTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get abilityName => $composableBuilder(
    column: $table.abilityName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEs => $composableBuilder(
    column: $table.nameEs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isHidden => $composableBuilder(
    column: $table.isHidden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnFilters(column),
  );

  $$PokemonTableFilterComposer get pokemonId {
    final $$PokemonTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pokemonId,
      referencedTable: $db.pokemon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTableFilterComposer(
            $db: $db,
            $table: $db.pokemon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PokemonAbilityTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PokemonAbilityTableTable> {
  $$PokemonAbilityTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get abilityName => $composableBuilder(
    column: $table.abilityName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEs => $composableBuilder(
    column: $table.nameEs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isHidden => $composableBuilder(
    column: $table.isHidden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  $$PokemonTableOrderingComposer get pokemonId {
    final $$PokemonTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pokemonId,
      referencedTable: $db.pokemon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTableOrderingComposer(
            $db: $db,
            $table: $db.pokemon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PokemonAbilityTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PokemonAbilityTableTable> {
  $$PokemonAbilityTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get abilityName => $composableBuilder(
    column: $table.abilityName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nameEs =>
      $composableBuilder(column: $table.nameEs, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<int> get isHidden =>
      $composableBuilder(column: $table.isHidden, builder: (column) => column);

  GeneratedColumn<int> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  $$PokemonTableAnnotationComposer get pokemonId {
    final $$PokemonTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pokemonId,
      referencedTable: $db.pokemon,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PokemonTableAnnotationComposer(
            $db: $db,
            $table: $db.pokemon,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PokemonAbilityTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PokemonAbilityTableTable,
          PokemonAbilityRow,
          $$PokemonAbilityTableTableFilterComposer,
          $$PokemonAbilityTableTableOrderingComposer,
          $$PokemonAbilityTableTableAnnotationComposer,
          $$PokemonAbilityTableTableCreateCompanionBuilder,
          $$PokemonAbilityTableTableUpdateCompanionBuilder,
          (PokemonAbilityRow, $$PokemonAbilityTableTableReferences),
          PokemonAbilityRow,
          PrefetchHooks Function({bool pokemonId})
        > {
  $$PokemonAbilityTableTableTableManager(
    _$AppDatabase db,
    $PokemonAbilityTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PokemonAbilityTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PokemonAbilityTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PokemonAbilityTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> pokemonId = const Value.absent(),
                Value<String> abilityName = const Value.absent(),
                Value<String> nameEs = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<int> isHidden = const Value.absent(),
                Value<int> slot = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PokemonAbilityTableCompanion(
                pokemonId: pokemonId,
                abilityName: abilityName,
                nameEs: nameEs,
                nameEn: nameEn,
                isHidden: isHidden,
                slot: slot,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int pokemonId,
                required String abilityName,
                Value<String> nameEs = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<int> isHidden = const Value.absent(),
                Value<int> slot = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PokemonAbilityTableCompanion.insert(
                pokemonId: pokemonId,
                abilityName: abilityName,
                nameEs: nameEs,
                nameEn: nameEn,
                isHidden: isHidden,
                slot: slot,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PokemonAbilityTableTable, PokemonAbilityRow>(
                    table,
                  ),
                  $$PokemonAbilityTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pokemonId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pokemonId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.pokemonId,
                        referencedTable: $$PokemonAbilityTableTableReferences
                            ._pokemonIdTable(db),
                        referencedColumn: $$PokemonAbilityTableTableReferences
                            ._pokemonIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PokemonAbilityTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PokemonAbilityTableTable,
      PokemonAbilityRow,
      $$PokemonAbilityTableTableFilterComposer,
      $$PokemonAbilityTableTableOrderingComposer,
      $$PokemonAbilityTableTableAnnotationComposer,
      $$PokemonAbilityTableTableCreateCompanionBuilder,
      $$PokemonAbilityTableTableUpdateCompanionBuilder,
      (PokemonAbilityRow, $$PokemonAbilityTableTableReferences),
      PokemonAbilityRow,
      PrefetchHooks Function({bool pokemonId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PokemonTableTableManager get pokemon =>
      $$PokemonTableTableManager(_db, _db.pokemon);
  $$TypeTableTableTableManager get typeTable =>
      $$TypeTableTableTableManager(_db, _db.typeTable);
  $$PokemonTypeTableTableManager get pokemonType =>
      $$PokemonTypeTableTableManager(_db, _db.pokemonType);
  $$FavoriteTableTableManager get favorite =>
      $$FavoriteTableTableManager(_db, _db.favorite);
  $$SyncStateTableTableManager get syncState =>
      $$SyncStateTableTableManager(_db, _db.syncState);
  $$PokemonStatTableTableManager get pokemonStat =>
      $$PokemonStatTableTableManager(_db, _db.pokemonStat);
  $$TypeEfficacyTableTableManager get typeEfficacy =>
      $$TypeEfficacyTableTableManager(_db, _db.typeEfficacy);
  $$TriviaResultTableTableManager get triviaResult =>
      $$TriviaResultTableTableManager(_db, _db.triviaResult);
  $$TriviaAnswerTableTableManager get triviaAnswer =>
      $$TriviaAnswerTableTableManager(_db, _db.triviaAnswer);
  $$AchievementTableTableManager get achievement =>
      $$AchievementTableTableManager(_db, _db.achievement);
  $$PokemonAbilityTableTableTableManager get pokemonAbilityTable =>
      $$PokemonAbilityTableTableTableManager(_db, _db.pokemonAbilityTable);
}
