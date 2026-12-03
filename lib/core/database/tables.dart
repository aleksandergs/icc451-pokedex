import 'package:drift/drift.dart';

@DataClassName('PokemonData')
@TableIndex(name: 'idx_pokemon_name', columns: {#name})
@TableIndex(name: 'idx_pokemon_dex', columns: {#pokedexNumber})
@TableIndex(name: 'idx_pokemon_species', columns: {#speciesId})
@TableIndex(name: 'idx_pokemon_generation', columns: {#generationId})
@TableIndex(name: 'idx_pokemon_total', columns: {#totalStats})
class Pokemon extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  IntColumn get speciesId => integer()();
  IntColumn get pokedexNumber => integer()();
  IntColumn get generationId => integer().nullable()();
  TextColumn get generationName => text().nullable()();
  IntColumn get updatedAt => integer()();

  /// Detalles extra
  TextColumn get displayNameEs => text().nullable()();
  TextColumn get displayNameEn => text().nullable()();
  IntColumn get isDefault => integer().withDefault(const Constant(1))();
  IntColumn get isLegendary => integer().withDefault(const Constant(0))();
  IntColumn get isMythical => integer().withDefault(const Constant(0))();
  IntColumn get height => integer().nullable()();
  IntColumn get weight => integer().nullable()();
  IntColumn get baseExperience => integer().nullable()();
  IntColumn get totalStats => integer().withDefault(const Constant(0))();
  TextColumn get typesJson => text().withDefault(const Constant('[]'))();
  TextColumn get statsJson => text().nullable()();
  TextColumn get abilitiesJson => text().nullable()();
  TextColumn get movesJson => text().nullable()();
  TextColumn get evolutionJson => text().nullable()();
  TextColumn get variantsJson => text().nullable()();
  TextColumn get eggGroupsJson => text().nullable()();
  TextColumn get genusEs => text().nullable()();
  TextColumn get genusEn => text().nullable()();
  TextColumn get flavorTextEs => text().nullable()();
  TextColumn get flavorTextEn => text().nullable()();
  TextColumn get habitat => text().nullable()();
  TextColumn get versionGroup => text().nullable()();
  IntColumn get detailSynced => integer().withDefault(const Constant(0))();
  TextColumn get contentHash => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

@DataClassName('TypeData')
class TypeTable extends Table {
  @override
  String get tableName => 'type';
  IntColumn get id => integer()();
  TextColumn get name => text()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

@DataClassName('PokemonTypeData')
@TableIndex(name: 'idx_pokemon_type_type', columns: {#typeId})
class PokemonType extends Table {
  IntColumn get pokemonId =>
      integer().references(Pokemon, #id, onDelete: KeyAction.cascade)();
  IntColumn get typeId =>
      integer().references(TypeTable, #id, onDelete: KeyAction.cascade)();
  IntColumn get slot => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{pokemonId, typeId};
}

@DataClassName('FavoriteData')
class Favorite extends Table {
  IntColumn get pokemonId =>
      integer().references(Pokemon, #id, onDelete: KeyAction.cascade)();
  IntColumn get createdAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{pokemonId};
}

@DataClassName('SyncStateData')
class SyncState extends Table {
  TextColumn get resource => text()();
  IntColumn get lastSyncedAt => integer().nullable()();
  TextColumn get status => text().nullable()();

  /// Estado del recurso `pokedex`: número de filas del catálogo remoto ya
  /// ingeridas (cursor del remoto). Permite reanudar la descarga tras reiniciar
  /// sin volver a bajar las páginas ya guardadas.
  TextColumn get nextPage => text().nullable()();
  TextColumn get message => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{resource};
}

@DataClassName('PokemonStatData')
class PokemonStat extends Table {
  IntColumn get pokemonId =>
      integer().references(Pokemon, #id, onDelete: KeyAction.cascade)();

  TextColumn get stat => text()();

  IntColumn get baseStat => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{pokemonId, stat};
}

@DataClassName('TypeEfficacyData')
class TypeEfficacy extends Table {
  TextColumn get damageType => text()();

  TextColumn get targetType => text()();

  /// 0, 50, 100, 200 o 400 (porcentaje, como los publica PokeAPI).
  IntColumn get factor => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{
    damageType,
    targetType,
  };
}

/// Partida de trivia
@DataClassName('TriviaResultData')
class TriviaResult extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get score => integer()();
  IntColumn get correctAnswers => integer()();
  IntColumn get totalQuestions => integer()();
  IntColumn get durationMs => integer().withDefault(const Constant(0))();

  /// Mejor racha de aciertos seguidos: alimenta el logro `streak_10`
  IntColumn get bestStreak => integer().withDefault(const Constant(0))();
  IntColumn get playedAt => integer()();
}

/// Respuesta individual de una partida
@DataClassName('TriviaAnswerData')
@TableIndex(name: 'idx_trivia_answer_result', columns: {#resultId})
class TriviaAnswer extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get resultId =>
      integer().references(TriviaResult, #id, onDelete: KeyAction.cascade)();
  IntColumn get pokemonId => integer().nullable()();
  BoolColumn get correct => boolean()();
  IntColumn get answeredAt => integer()();
}

/// Logro desbloqueado. Los umbrales viven en el dominio
@DataClassName('AchievementData')
class Achievement extends Table {
  TextColumn get code => text()();
  IntColumn get unlockedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{code};
}

/// Habilidad de un Pokémon.
@DataClassName('PokemonAbilityRow')
@TableIndex(name: 'idx_pokemon_ability_name', columns: {#abilityName})
class PokemonAbilityTable extends Table {
  @override
  String get tableName => 'pokemon_ability';

  IntColumn get pokemonId =>
      integer().references(Pokemon, #id, onDelete: KeyAction.cascade)();

  /// Slug de PokeAPI (`static`, `lightning-rod`…): es la clave del filtro
  TextColumn get abilityName => text()();

  TextColumn get nameEs => text().withDefault(const Constant(''))();
  TextColumn get nameEn => text().withDefault(const Constant(''))();

  IntColumn get isHidden => integer().withDefault(const Constant(0))();
  IntColumn get slot => integer().withDefault(const Constant(1))();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{pokemonId, abilityName};
}
