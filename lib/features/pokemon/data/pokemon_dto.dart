import 'dart:math' as math;

import '../domain/pokemon.dart';

/// DTO de un Pokémon tal como llega de GraphQL.
class PokemonDto {
  const PokemonDto({
    required this.id,
    required this.name,
    required this.speciesId,
    required this.pokedexNumber,
    required this.generationId,
    required this.generationName,
    required this.types,
    required this.nameEs,
    required this.nameEn,
    required this.height,
    required this.weight,
    required this.baseExperience,
    required this.stats,
    this.isDefault = true,
    this.isLegendary = false,
    this.isMythical = false,
    this.abilities = const <PokemonAbility>[],
    this.moves = const <PokemonMove>[],
    this.evolution = const <EvolutionNode>[],
    this.variants = const <PokemonFormOption>[],
    this.eggGroups = const <String>[],
    this.matchups = const <String, double>{},
    this.genusEs = '',
    this.genusEn = '',
    this.flavorEs = '',
    this.flavorEn = '',
    this.habitat,
    this.versionGroup,
    this.evolutionChainId,
    this.detailSynced = false,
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
  final int height;
  final int weight;
  final int baseExperience;
  final bool isDefault;
  final bool isLegendary;
  final bool isMythical;
  final PokemonStats stats;
  final List<PokemonAbility> abilities;
  final List<PokemonMove> moves;
  final List<EvolutionNode> evolution;
  final List<PokemonFormOption> variants;
  final List<String> eggGroups;
  final Map<String, double> matchups;
  final String genusEs;
  final String genusEn;
  final String flavorEs;
  final String flavorEn;
  final String? habitat;
  final String? versionGroup;
  final int? evolutionChainId;
  final bool detailSynced;

  PokemonSummary toSummary({bool isFavorite = false}) => PokemonSummary(
    id: id,
    name: name,
    nameEs: nameEs,
    nameEn: nameEn,
    pokedexNumber: pokedexNumber,
    speciesId: speciesId,
    types: types,
    generationId: generationId,
    generationName: generationName,
    totalStats: stats.total,
    isFavorite: isFavorite,
    detailSynced: detailSynced,
    isLegendary: isLegendary,
    isMythical: isMythical,
  );

  /// Copia el DTO cambiando solo lo indicado. Evita reconstruirlo campo a campo
  /// en el repositorio (así los campos nuevos no se pierden al añadirlos).
  PokemonDto copyWith({Map<String, double>? matchups, bool? detailSynced}) =>
      PokemonDto(
        id: id,
        name: name,
        speciesId: speciesId,
        pokedexNumber: pokedexNumber,
        generationId: generationId,
        generationName: generationName,
        types: types,
        nameEs: nameEs,
        nameEn: nameEn,
        height: height,
        weight: weight,
        baseExperience: baseExperience,
        isDefault: isDefault,
        isLegendary: isLegendary,
        isMythical: isMythical,
        stats: stats,
        abilities: abilities,
        moves: moves,
        evolution: evolution,
        variants: variants,
        eggGroups: eggGroups,
        matchups: matchups ?? this.matchups,
        genusEs: genusEs,
        genusEn: genusEn,
        flavorEs: flavorEs,
        flavorEn: flavorEn,
        habitat: habitat,
        versionGroup: versionGroup,
        evolutionChainId: evolutionChainId,
        detailSynced: detailSynced ?? this.detailSynced,
      );

  /// nodo de la consulta de catalogo (`kCatalogQuery`).
  factory PokemonDto.fromCatalogNode(Map<String, dynamic> node) {
    final Map<String, dynamic> species = asMap(node['pokemonspecy']);
    final Map<String, dynamic> generation = asMap(species['generation']);
    final int id = asInt(node['id']);

    return PokemonDto(
      id: id,
      name: asString(node['name']),
      speciesId: asInt(node['pokemon_species_id'], fallback: id),
      pokedexNumber: id,
      generationId: asInt(species['generation_id']),
      generationName: asString(generation['name']),
      types: parseTypes(node['pokemontypes']),
      nameEs: localizedName(species, 'es'),
      nameEn: localizedName(species, 'en'),
      height: asInt(node['height']),
      weight: asInt(node['weight']),
      baseExperience: asInt(node['base_experience']),
      isDefault: node['is_default'] as bool? ?? true,
      isLegendary: species['is_legendary'] as bool? ?? false,
      isMythical: species['is_mythical'] as bool? ?? false,
      stats: parseStats(node['pokemonstats']),

      /// El índice trae las habilidades para que el filtro por habilidad
      /// funcione sin haber abierto el detalle
      abilities: ((node['pokemonabilities'] as List<dynamic>?) ??
              const <dynamic>[])
          .map((dynamic e) => parseAbility(asMap(e)))
          .where((PokemonAbility ability) => ability.name.isNotEmpty)
          .toList(growable: false),
      evolutionChainId: species['evolution_chain_id'] == null
          ? null
          : asInt(species['evolution_chain_id']),
    );
  }

  /// Combina el nodo de detalle con los movimientos, la evolución y los *matchups* calculados por el repositorio.
  factory PokemonDto.fromDetailPayload({
    required Map<String, dynamic> node,
    required Map<String, dynamic> species,
    required List<dynamic> variants,
    required List<PokemonMove> moves,
    required List<EvolutionNode> evolution,
    required Map<String, double> matchups,
    String? versionGroup,
    int? evolutionChainId,
  }) {
    final Map<String, dynamic> generation = asMap(species['generation']);
    final List<dynamic> abilityNodes =
        (node['pokemonabilities'] as List<dynamic>?) ?? const <dynamic>[];

    return PokemonDto(
      id: asInt(node['id']),
      name: asString(node['name']),
      speciesId: asInt(node['pokemon_species_id'], fallback: asInt(node['id'])),
      pokedexNumber: asInt(node['id']),
      nameEs: localizedName(species, 'es'),
      nameEn: localizedName(species, 'en'),
      generationId: asInt(species['generation_id']),
      generationName: asString(generation['name']),
      height: asInt(node['height']),
      weight: asInt(node['weight']),
      baseExperience: asInt(node['base_experience']),
      isDefault: node['is_default'] as bool? ?? true,
      isLegendary: species['is_legendary'] as bool? ?? false,
      isMythical: species['is_mythical'] as bool? ?? false,
      types: parseTypes(node['pokemontypes']),
      stats: parseStats(node['pokemonstats']),
      abilities: abilityNodes
          .map((dynamic e) => parseAbility(asMap(e)))
          .toList(growable: false),
      moves: moves,
      evolution: evolution,
      variants: variants
          .map((dynamic e) => parseVariant(asMap(e)))
          .toList(growable: false),
      eggGroups:
          ((species['pokemonegggroups'] as List<dynamic>?) ?? const <dynamic>[])
              .map((dynamic e) => asString(asMap(asMap(e)['egggroup'])['name']))
              .where((String value) => value.isNotEmpty)
              .toList(growable: false),
      matchups: matchups,
      genusEs: localizedField(species, 'genus', 'es'),
      genusEn: localizedField(species, 'genus', 'en'),
      flavorEs: sanitize(localizedFlavor(species, 'es')),
      flavorEn: sanitize(localizedFlavor(species, 'en')),
      habitat: asString(asMap(species['pokemonhabitat'])['name']),
      versionGroup: versionGroup,
      evolutionChainId: evolutionChainId,
      detailSynced: true,
    );
  }

  static List<PokeType> parseTypes(dynamic raw) =>
      ((raw as List<dynamic>?) ?? const <dynamic>[])
          .map((dynamic entry) {
            final Map<String, dynamic> type = asMap(asMap(entry)['type']);
            return PokeType(
              id: asInt(type['id']),
              name: asString(type['name']),
            );
          })
          .where((PokeType type) => type.name.isNotEmpty)
          .toList(growable: false);

  static PokemonStats parseStats(dynamic raw) {
    final Map<String, int> values = <String, int>{};
    for (final dynamic entry in (raw as List<dynamic>?) ?? const <dynamic>[]) {
      final Map<String, dynamic> map = asMap(entry);
      final String key = asString(asMap(map['stat'])['name']);
      if (key.isNotEmpty) values[key] = asInt(map['base_stat']);
    }
    return PokemonStats(values);
  }

  static PokemonAbility parseAbility(Map<String, dynamic> node) {
    final Map<String, dynamic> ability = asMap(node['ability']);
    final List<dynamic> effects =
        (ability['abilityeffecttexts'] as List<dynamic>?) ?? const <dynamic>[];
    final String effect = effects.isEmpty
        ? ''
        : asString(asMap(effects.first)['short_effect']);

    return PokemonAbility(
      name: asString(ability['name']),
      nameEs: localizedName(ability, 'es'),
      nameEn: localizedName(ability, 'en'),
      isHidden: node['is_hidden'] as bool? ?? false,
      shortEffect: truncate(effect, 160),
    );
  }

  static PokemonFormOption parseVariant(Map<String, dynamic> node) =>
      PokemonFormOption(
        id: asInt(node['id']),
        name: asString(node['name']),
        isDefault: node['is_default'] as bool? ?? false,
        types: parseTypes(node['pokemontypes'])
            .map((PokeType t) => t.name)
            .toList(growable: false),
      );

  static String localizedName(Map<String, dynamic> node, String language) {
    final List<dynamic> names =
        (node['pokemonspeciesnames'] as List<dynamic>?) ??
        (node['abilitynames'] as List<dynamic>?) ??
        const <dynamic>[];
    final int languageId = language == 'es' ? 7 : 9;
    for (final dynamic entry in names) {
      final Map<String, dynamic> map = asMap(entry);
      if (asInt(map['language_id']) == languageId) {
        return asString(map['name']);
      }
    }
    return '';
  }

  static String localizedField(
    Map<String, dynamic> species,
    String field,
    String language,
  ) {
    final int languageId = language == 'es' ? 7 : 9;
    for (final dynamic entry
        in (species['pokemonspeciesnames'] as List<dynamic>?) ??
            const <dynamic>[]) {
      final Map<String, dynamic> map = asMap(entry);
      if (asInt(map['language_id']) == languageId) {
        return asString(map[field]);
      }
    }
    return '';
  }

  static String localizedFlavor(Map<String, dynamic> species, String language) {
    final int languageId = language == 'es' ? 7 : 9;
    final List<dynamic> texts =
        (species['pokemonspeciesflavortexts'] as List<dynamic>?) ??
        const <dynamic>[];
    for (final dynamic entry in texts) {
      final Map<String, dynamic> map = asMap(entry);
      if (asInt(map['language_id']) == languageId) {
        return asString(map['flavor_text']);
      }
    }
    return texts.isEmpty ? '' : asString(asMap(texts.first)['flavor_text']);
  }

  static String sanitize(String value) => value
      .replaceAll('\n', ' ')
      .replaceAll('\f', ' ')
      .replaceAll('\u00ad', '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  static String truncate(String value, int max) {
    final String clean = sanitize(value);
    if (clean.length <= max) return clean;
    return '${clean.substring(0, max - 1).trimRight()}…';
  }

  static Map<String, dynamic> asMap(dynamic value) =>
      value is Map<String, dynamic> ? value : const <String, dynamic>{};

  static String asString(dynamic value) => value == null ? '' : '$value';

  static int asInt(dynamic value, {int fallback = 0}) =>
      value is num ? value.toInt() : int.tryParse('$value') ?? fallback;
}

/// Convierte los movimientos crudos de GraphQL al modelo de dominio
List<PokemonMove> parseMoves(List<dynamic> nodes) => nodes
    .map((dynamic entry) {
      final Map<String, dynamic> node = entry is Map<String, dynamic>
          ? entry
          : <String, dynamic>{};
      final Map<String, dynamic> move = node['move'] is Map<String, dynamic>
          ? node['move'] as Map<String, dynamic>
          : <String, dynamic>{};
      return PokemonMove(
        name: '${move['name'] ?? ''}',
        level: node['level'] is num ? (node['level'] as num).toInt() : 0,
        method:
            '${(node['movelearnmethod'] as Map<String, dynamic>?)?['name'] ?? ''}',
        typeName: '${(move['type'] as Map<String, dynamic>?)?['name'] ?? ''}',
        power: (move['power'] as num?)?.toInt(),
        pp: (move['pp'] as num?)?.toInt(),
        accuracy: (move['accuracy'] as num?)?.toInt(),
      );
    })
    .toList(growable: false);

/// Construye el bosque evolutivo a partir de las especies de la cadena
List<EvolutionNode> buildEvolutionForest(List<dynamic> speciesRows) {
  final Map<int, EvolutionNode> nodes = <int, EvolutionNode>{};
  final Map<int, int?> parents = <int, int?>{};

  for (final dynamic entry in speciesRows) {
    final Map<String, dynamic> species = entry is Map<String, dynamic>
        ? entry
        : <String, dynamic>{};
    final int id = species['id'] is num ? (species['id'] as num).toInt() : 0;
    if (id == 0) continue;

    final List<dynamic> pokemons =
        (species['pokemons'] as List<dynamic>?) ?? const <dynamic>[];
    final Map<String, dynamic> defaultForm = pokemons.isEmpty
        ? <String, dynamic>{}
        : pokemons.first as Map<String, dynamic>;

    final List<dynamic> evolutions =
        (species['pokemonevolutions'] as List<dynamic>?) ?? const <dynamic>[];
    final Map<String, dynamic> evolution = evolutions.isEmpty
        ? <String, dynamic>{}
        : evolutions.first as Map<String, dynamic>;

    nodes[id] = EvolutionNode(
      speciesId: id,
      pokemonId: defaultForm['id'] is num
          ? (defaultForm['id'] as num).toInt()
          : null,
      nameEs: nameFor(species, 7),
      nameEn: nameFor(species, 9),
      types: ((defaultForm['pokemontypes'] as List<dynamic>? ?? const <dynamic>[])
          .map(
            (dynamic e) =>
                '${((e as Map<String, dynamic>)['type'] as Map<String, dynamic>)['name']}',
          )
          .toList(growable: false)),
      requirement: evolutions.isEmpty
          ? null
          : EvolutionRequirement(
              trigger:
                  '${(evolution['evolutiontrigger'] as Map<String, dynamic>?)?['name'] ?? 'level-up'}',
              minLevel: (evolution['min_level'] as num?)?.toInt(),
              item:
                  (evolution['item'] as Map<String, dynamic>?)?['name']
                      as String?,
              timeOfDay: evolution['time_of_day'] as String?,
              minHappiness: (evolution['min_happiness'] as num?)?.toInt(),
              location:
                  (evolution['location'] as Map<String, dynamic>?)?['name']
                      as String?,
              needsRain: evolution['needs_overworld_rain'] as bool? ?? false,
              upsideDown: evolution['turn_upside_down'] as bool? ?? false,
            ),
    );
    parents[id] = species['evolves_from_species_id'] is num
        ? (species['evolves_from_species_id'] as num).toInt()
        : null;
  }

  final List<EvolutionNode> roots = <EvolutionNode>[];
  for (final MapEntry<int, int?> entry in parents.entries) {
    if (nodes[entry.value] == null) roots.add(nodes[entry.key]!);
  }

  /// Se reconstruye el arbol de abajo hacia arriba para poder anidar hijos
  for (final MapEntry<int, int?> entry in parents.entries) {
    final EvolutionNode? parent = nodes[entry.value];
    if (parent == null) continue;
    final EvolutionNode child = nodes[entry.key]!;
    nodes[entry.value!] = parent.copyWith(
      children: <EvolutionNode>[...parent.children, child],
    );
  }

  return roots
      .map((EvolutionNode node) => deepCopy(node, nodes))
      .toList(growable: false);
}

EvolutionNode deepCopy(EvolutionNode node, Map<int, EvolutionNode> nodes) {
  final EvolutionNode current = nodes[node.speciesId] ?? node;
  return current.copyWith(
    children: current.children
        .map((EvolutionNode child) => deepCopy(child, nodes))
        .toList(growable: false),
  );
}

String nameFor(Map<String, dynamic> species, int languageId) {
  for (final dynamic entry
      in (species['pokemonspeciesnames'] as List<dynamic>?) ??
          const <dynamic>[]) {
    final Map<String, dynamic> map = entry as Map<String, dynamic>;
    if ((map['language_id'] as num?)?.toInt() == languageId) {
      return '${map['name']}';
    }
  }
  return '';
}

/// Calcula los multiplicadores defensivos frente a cada tipo.
Map<String, double> computeMatchups(
  List<String> defendingTypes,
  List<Map<String, Object?>> efficacyRows,
) {
  if (defendingTypes.isEmpty) return const <String, double>{};

  final Map<String, double> multipliers = <String, double>{};
  for (final Map<String, Object?> row in efficacyRows) {
    final String attacker = '${row['damage_type']}';
    final String defender = '${row['target_type']}';

    /// Un Pokémon con dos tipos iguales recibe el multiplicador dos veces.
    final int occurrences = defendingTypes
        .where((String type) => type == defender)
        .length;
    if (occurrences == 0) continue;
    final int factor = (row['factor'] as num?)?.toInt() ?? 100;
    multipliers[attacker] =
        (multipliers[attacker] ?? 1.0) * math.pow(factor / 100.0, occurrences);
  }
  multipliers.removeWhere((String _, double value) => value == 1.0);
  return multipliers;
}
