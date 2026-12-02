import 'pokemon.dart';

/// Opción de filtro por tipo con la cantidad de coincidencias locales
class PokeTypeOption {
  const PokeTypeOption({required this.type, required this.localCount});

  final PokeType type;

  /// Pokémon locales que tienen este tipo
  final int localCount;

  bool get hasLocalMatches => localCount > 0;
}

/// Opción de filtro por generación con la cantidad de coincidencias locales
class GenerationOption {
  const GenerationOption({required this.generation, required this.localCount});

  final int generation;

  /// Pokémon locales de esta generación
  final int localCount;

  bool get hasLocalMatches => localCount > 0;
}

/// Catálogo de tipos de PokeAPI (ids estables, en el orden en que los publica)
const List<PokeType> kPokemonTypeCatalog = <PokeType>[
  PokeType(id: 1, name: 'normal'),
  PokeType(id: 10, name: 'fire'),
  PokeType(id: 11, name: 'water'),
  PokeType(id: 13, name: 'electric'),
  PokeType(id: 12, name: 'grass'),
  PokeType(id: 15, name: 'ice'),
  PokeType(id: 2, name: 'fighting'),
  PokeType(id: 4, name: 'poison'),
  PokeType(id: 5, name: 'ground'),
  PokeType(id: 3, name: 'flying'),
  PokeType(id: 14, name: 'psychic'),
  PokeType(id: 7, name: 'bug'),
  PokeType(id: 6, name: 'rock'),
  PokeType(id: 8, name: 'ghost'),
  PokeType(id: 16, name: 'dragon'),
  PokeType(id: 17, name: 'dark'),
  PokeType(id: 9, name: 'steel'),
  PokeType(id: 18, name: 'fairy'),
  PokeType(id: 19, name: 'stellar'),
  PokeType(id: 10001, name: 'unknown'),
];

/// Generaciones soportadas por PokeAPI
const List<int> kPokemonGenerationCatalog = <int>[1, 2, 3, 4, 5, 6, 7, 8, 9];
