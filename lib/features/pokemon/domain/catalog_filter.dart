import 'dart:convert';

/// Criterios de ordenación del catálogo
enum PokemonSort { dexAsc, dexDesc, nameAsc, nameDesc, totalStatsDesc }

/// Filtros activos del catálogo, se persisten entre sesiones
class CatalogFilter {
  const CatalogFilter({
    this.search = '',
    this.types = const <String>{},
    this.generations = const <int>{},
    this.abilities = const <String>{},
    this.sort = PokemonSort.dexAsc,
  });

  final String search;
  final Set<String> types;
  final Set<int> generations;

  /// Habilidades seleccionadas
  final Set<String> abilities;
  final PokemonSort sort;

  bool get hasActiveFilters =>
      search.trim().isNotEmpty ||
      types.isNotEmpty ||
      generations.isNotEmpty ||
      abilities.isNotEmpty;

  CatalogFilter copyWith({
    String? search,
    Set<String>? types,
    Set<int>? generations,
    Set<String>? abilities,
    PokemonSort? sort,
  }) => CatalogFilter(
    search: search ?? this.search,
    types: types ?? this.types,
    generations: generations ?? this.generations,
    abilities: abilities ?? this.abilities,
    sort: sort ?? this.sort,
  );

  CatalogFilter toggleType(String type) {
    final Set<String> next = Set<String>.of(types);
    if (!next.remove(type)) next.add(type);
    return copyWith(types: next);
  }

  CatalogFilter toggleGeneration(int generation) {
    final Set<int> next = Set<int>.of(generations);
    if (!next.remove(generation)) next.add(generation);
    return copyWith(generations: next);
  }

  CatalogFilter toggleAbility(String ability) {
    final Set<String> next = Set<String>.of(abilities);
    if (!next.remove(ability)) next.add(ability);
    return copyWith(abilities: next);
  }

  CatalogFilter clearSelection() => CatalogFilter(sort: sort);

  String encode() => jsonEncode(<String, dynamic>{
    'search': search,
    'types': types.toList(),
    'generations': generations.toList(),
    'abilities': abilities.toList(),
    'sort': sort.name,
  });

  static CatalogFilter? decode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final Map<String, dynamic> json = jsonDecode(raw) as Map<String, dynamic>;
      return CatalogFilter(
        search: json['search'] as String? ?? '',
        types: _stringSet(json['types']),
        generations: (json['generations'] as List<dynamic>? ?? const <dynamic>[])
            .map((dynamic e) => (e as num).toInt())
            .toSet(),

        /// Los filtros guardados por versiones anteriores no tienen habilidades
        abilities: _stringSet(json['abilities']),
        sort: PokemonSort.values.firstWhere(
          (PokemonSort value) => value.name == json['sort'],
          orElse: () => PokemonSort.dexAsc,
        ),
      );
    } on FormatException {
      return null;
    }
  }

  static Set<String> _stringSet(Object? raw) =>
      (raw as List<dynamic>? ?? const <dynamic>[])
          .map((dynamic e) => '$e')
          .toSet();
}
