import 'dart:convert';

/// Criterios de ordenación del catálogo
enum PokemonSort { dexAsc, dexDesc, nameAsc, nameDesc, totalStatsDesc }

/// Filtros activos del catálogo, se persisten entre sesiones
class CatalogFilter {
  const CatalogFilter({
    this.search = '',
    this.types = const <String>{},
    this.generations = const <int>{},
    this.sort = PokemonSort.dexAsc,
  });

  final String search;
  final Set<String> types;
  final Set<int> generations;
  final PokemonSort sort;

  bool get hasActiveFilters =>
      search.trim().isNotEmpty || types.isNotEmpty || generations.isNotEmpty;

  CatalogFilter copyWith({
    String? search,
    Set<String>? types,
    Set<int>? generations,
    PokemonSort? sort,
  }) => CatalogFilter(
    search: search ?? this.search,
    types: types ?? this.types,
    generations: generations ?? this.generations,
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

  CatalogFilter clearSelection() => CatalogFilter(sort: sort);

  String encode() => jsonEncode(<String, dynamic>{
    'search': search,
    'types': types.toList(),
    'generations': generations.toList(),
    'sort': sort.name,
  });

  static CatalogFilter? decode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final Map<String, dynamic> json = jsonDecode(raw) as Map<String, dynamic>;
      return CatalogFilter(
        search: json['search'] as String? ?? '',
        types: (json['types'] as List<dynamic>? ?? const <dynamic>[])
            .map((dynamic e) => '$e')
            .toSet(),
        generations:
            (json['generations'] as List<dynamic>? ?? const <dynamic>[])
                .map((dynamic e) => (e as num).toInt())
                .toSet(),
        sort: PokemonSort.values.firstWhere(
          (PokemonSort value) => value.name == json['sort'],
          orElse: () => PokemonSort.dexAsc,
        ),
      );
    } on FormatException {
      return null;
    }
  }
}
