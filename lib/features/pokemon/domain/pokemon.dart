/// Entidades del dominio de Pokemon.
library;

import '../../../core/network/pokeapi_urls.dart';

/// 'PokemonType' hace conflicto con el nombre de la tabla
class PokeType {
  const PokeType({required this.id, required this.name});

  final int id;
  final String name;

  @override
  bool operator ==(Object other) =>
      other is PokeType && other.id == id && other.name == name;

  @override
  int get hashCode => Object.hash(id, name);
}

/// Resumen basico de los datos del pokemon (vistos desde la pokedex)
class PokemonSummary {
  const PokemonSummary({
    required this.id,
    required this.name,
    required this.pokedexNumber,
    required this.speciesId,
    required this.types,
    required this.generationId,
    required this.generationName,
    required this.nameEs,
    required this.nameEn,
    required this.totalStats,
    required this.isFavorite,
    required this.detailSynced,
    this.isLegendary = false,
    this.isMythical = false,
  });

  final int id;
  final String name;
  final int speciesId;
  final int pokedexNumber;
  final int generationId;
  final String generationName;
  final List<PokeType> types;
  final String nameEs;
  final String nameEn;
  final int totalStats;
  final bool isFavorite;
  final bool detailSynced;
  final bool isLegendary;
  final bool isMythical;

  String localizedName(String languageCode) {
    final String localized = languageCode == 'es' ? nameEs : nameEn;
    final String fallback = localized.isNotEmpty
        ? localized
        : (nameEn.isNotEmpty ? nameEn : name);
    return fallback.isEmpty ? name : fallback;
  }

  /// #xxxx con padding de 0s
  String get formattedDex => '#${pokedexNumber.toString().padLeft(4, '0')}';
  String get artworkUrl => PokeApiUrls.artwork(id);
  String get shinyArtworkUrl => PokeApiUrls.artworkShiny(id);

  PokemonSummary copyWith({bool? isFavorite, bool? detailSynced}) =>
      PokemonSummary(
        id: id,
        name: name,
        nameEs: nameEs,
        nameEn: nameEn,
        pokedexNumber: pokedexNumber,
        speciesId: speciesId,
        types: types,
        generationId: generationId,
        generationName: generationName,
        totalStats: totalStats,
        isFavorite: isFavorite ?? this.isFavorite,
        detailSynced: detailSynced ?? this.detailSynced,
        isLegendary: isLegendary,
        isMythical: isMythical,
      );
}

class PokemonStats {
  const PokemonStats(this.values);

  static const List<String> order = <String>[
    'hp',
    'attack',
    'defense',
    'special-attack',
    'special-defense',
    'speed',
  ];

  final Map<String, int> values;

  int value(String key) => values[key] ?? 0;

  int get total => values.values.fold<int>(0, (int sum, int v) => sum + v);

  Map<String, dynamic> toJson() => values;

  factory PokemonStats.fromJson(Map<String, dynamic> json) => PokemonStats(
    json.map(
      (String key, dynamic value) =>
          MapEntry<String, int>(key, (value as num).toInt()),
    ),
  );

  static const PokemonStats empty = PokemonStats(<String, int>{});
}

class PokemonAbility {
  const PokemonAbility({
    required this.name,
    required this.nameEs,
    required this.nameEn,
    required this.isHidden,
    required this.shortEffect,
  });

  final String name;
  final String nameEs;
  final String nameEn;

  final bool isHidden;

  /// Efecto resumido, recortado a 160 caracteres
  final String shortEffect;

  String localizedName(String languageCode) =>
      languageCode == 'es' && nameEs.isNotEmpty ? nameEs : nameEn;
}

class PokemonMove {
  const PokemonMove({
    required this.name,
    required this.level,
    required this.method,
    required this.typeName,
    this.power,
    this.pp,
    this.accuracy,
  });

  final String name;
  final int level;

  final String method;
  final String typeName;
  final int? power;
  final int? pp;
  final int? accuracy;

  String get displayName => name
      .split('-')
      .map(
        (String part) => part.isEmpty
            ? part
            : '${part[0].toUpperCase()}${part.substring(1)}',
      )
      .join(' ');
}

/// Requisito de evolución en forma estructurada para mostrarlo traducido
class EvolutionRequirement {
  const EvolutionRequirement({
    required this.trigger,
    this.minLevel,
    this.item,
    this.heldItem,
    this.timeOfDay,
    this.minHappiness,
    this.location,
    this.needsRain = false,
    this.upsideDown = false,
    this.knownMove,
  });

  final String trigger;
  final int? minLevel;
  final String? item;
  final String? heldItem;
  final String? timeOfDay;
  final int? minHappiness;
  final String? location;
  final bool needsRain;
  final bool upsideDown;
  final String? knownMove;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'trigger': trigger,
    if (minLevel != null) 'minLevel': minLevel,
    if (item != null) 'item': item,
    if (heldItem != null) 'heldItem': heldItem,
    if (timeOfDay != null && timeOfDay!.isNotEmpty) 'timeOfDay': timeOfDay,
    if (minHappiness != null) 'minHappiness': minHappiness,
    if (location != null) 'location': location,
    if (needsRain) 'needsRain': needsRain,
    if (upsideDown) 'upsideDown': upsideDown,
    if (knownMove != null) 'knownMove': knownMove,
  };

  factory EvolutionRequirement.fromJson(Map<String, dynamic> json) =>
      EvolutionRequirement(
        trigger: json['trigger'] as String? ?? 'level-up',
        minLevel: (json['minLevel'] as num?)?.toInt(),
        item: json['item'] as String?,
        heldItem: json['heldItem'] as String?,
        timeOfDay: json['timeOfDay'] as String?,
        minHappiness: (json['minHappiness'] as num?)?.toInt(),
        location: json['location'] as String?,
        needsRain: json['needsRain'] as bool? ?? false,
        upsideDown: json['upsideDown'] as bool? ?? false,
        knownMove: json['knownMove'] as String?,
      );
}

/// Nodo del arbol evolutivo
class EvolutionNode {
  const EvolutionNode({
    required this.speciesId,
    required this.nameEs,
    required this.nameEn,
    required this.types,
    this.pokemonId,
    this.requirement,
    this.children = const <EvolutionNode>[],
  });

  final int speciesId;
  final int? pokemonId;
  final String nameEs;
  final String nameEn;
  final List<String> types;
  final EvolutionRequirement? requirement;
  final List<EvolutionNode> children;

  String localizedName(String languageCode) =>
      languageCode == 'es' && nameEs.isNotEmpty ? nameEs : nameEn;

  EvolutionNode copyWith({List<EvolutionNode>? children}) => EvolutionNode(
    speciesId: speciesId,
    pokemonId: pokemonId,
    nameEs: nameEs,
    nameEn: nameEn,
    types: types,
    requirement: requirement,
    children: children ?? this.children,
  );

  Map<String, dynamic> toJson() => <String, dynamic>{
    'speciesId': speciesId,
    if (pokemonId != null) 'pokemonId': pokemonId,
    'nameEs': nameEs,
    'nameEn': nameEn,
    'types': types,
    if (requirement != null) 'requirement': requirement!.toJson(),
    if (children.isNotEmpty)
      'children': children.map((EvolutionNode c) => c.toJson()).toList(),
  };

  factory EvolutionNode.fromJson(Map<String, dynamic> json) => EvolutionNode(
    speciesId: (json['speciesId'] as num).toInt(),
    pokemonId: (json['pokemonId'] as num?)?.toInt(),
    nameEs: json['nameEs'] as String? ?? '',
    nameEn: json['nameEn'] as String? ?? '',
    types: (json['types'] as List<dynamic>? ?? const <dynamic>[])
        .map((dynamic e) => '$e')
        .toList(),
    requirement: json['requirement'] == null
        ? null
        : EvolutionRequirement.fromJson(
            json['requirement'] as Map<String, dynamic>,
          ),
    children: (json['children'] as List<dynamic>? ?? const <dynamic>[])
        .map((dynamic e) => EvolutionNode.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

/// Variante o forma alternativa (Alolan, Mega, etc)
class PokemonFormOption {
  const PokemonFormOption({
    required this.id,
    required this.name,
    required this.types,
    required this.isDefault,
  });

  final int id;
  final String name;
  final List<String> types;
  final bool isDefault;

  /// Nombre legible derivado de `charizard-mega-x` -> «Mega X».
  String labelFor(String speciesName) {
    if (!name.contains('-')) return _titleCase(name);
    final String suffix = name.substring(name.indexOf('-') + 1);
    return _titleCase(suffix.replaceAll('-', ' '));
  }

  static String _titleCase(String value) => value
      .split(' ')
      .where((String part) => part.isNotEmpty)
      .map((String part) => '${part[0].toUpperCase()}${part.substring(1)}')
      .join(' ');
}

/// Detalle completo de un Pokemon.
class PokemonDetail {
  const PokemonDetail({
    required this.summary,
    required this.heightDecimeters,
    required this.weightHectograms,
    required this.stats,
    required this.abilities,
    required this.moves,
    required this.evolution,
    required this.variants,
    required this.eggGroups,
    required this.matchups,
    this.genusEs = '',
    this.genusEn = '',
    this.flavorEs = '',
    this.flavorEn = '',
    this.habitat,
    this.versionGroup,
  });

  final PokemonSummary summary;
  final int heightDecimeters;
  final int weightHectograms;
  final PokemonStats stats;
  final List<PokemonAbility> abilities;
  final List<PokemonMove> moves;
  final List<EvolutionNode> evolution;
  final List<PokemonFormOption> variants;
  final List<String> eggGroups;

  /// Multiplicador de daño recibido por tipo atacante, solo valores no iguales ×1
  final Map<String, double> matchups;

  final String genusEs;
  final String genusEn;
  final String flavorEs;
  final String flavorEn;
  final String? habitat;
  final String? versionGroup;

  double get heightMeters => heightDecimeters / 10;
  double get weightKilograms => weightHectograms / 10;

  String genus(String languageCode) =>
      languageCode == 'es' && genusEs.isNotEmpty ? genusEs : genusEn;

  String flavor(String languageCode) =>
      languageCode == 'es' && flavorEs.isNotEmpty ? flavorEs : flavorEn;

  List<PokemonMove> movesByMethod(String method) =>
      moves.where((PokemonMove m) => m.method == method).toList();

  Map<String, double> get weaknesses => <String, double>{
    for (final MapEntry<String, double> e in matchups.entries)
      if (e.value > 1) e.key: e.value,
  };

  Map<String, double> get resistances => <String, double>{
    for (final MapEntry<String, double> e in matchups.entries)
      if (e.value < 1) e.key: e.value,
  };
}
