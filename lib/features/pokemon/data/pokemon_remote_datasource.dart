import '../../../../core/network/graphql_client.dart';
import '../../../../core/network/pokeapi_queries.dart';
import '../domain/pokemon.dart';
import 'pokemon_dto.dart';

/// fuente remota GraphQL (PokeAPI).
class PokemonRemoteDataSource {
  PokemonRemoteDataSource(this._client);

  final GraphQlClient _client;

  /// Cantidad total de Pokémon por defecto en PokeAPI.
  Future<int> catalogTotal() async {
    final Map<String, dynamic> data = await _client.query(kCatalogCountQuery);
    final Map<String, dynamic> aggregate =
        (data['pokemon_aggregate'] as Map<String, dynamic>?) ??
        const <String, dynamic>{};
    final Map<String, dynamic> inner =
        (aggregate['aggregate'] as Map<String, dynamic>?) ??
        const <String, dynamic>{};
    return (inner['count'] as num?)?.toInt() ?? 0;
  }

  /// Lote del indice del catalogo (consulta ligera, en orden de Pokédex).
  /// Es la única descarga que "ordena" el catálogo local: las páginas que ve el
  /// usuario se resuelven después en SQL, así los filtros y el orden no
  /// dependen del remoto.
  Future<List<PokemonDto>> fetchCatalogIndex({
    required int limit,
    required int offset,
  }) async {
    final Map<String, dynamic> data = await _client.query(
      kCatalogIndexQuery,
      variables: <String, dynamic>{'limit': limit, 'offset': offset},
    );
    final List<dynamic> nodes =
        (data['pokemon'] as List<dynamic>?) ?? const <dynamic>[];
    return nodes
        .whereType<Map<String, dynamic>>()
        .map(PokemonDto.fromCatalogNode)
        .toList(growable: false);
  }

  Future<PokemonDto?> fetchDetail(int pokemonId, {int? speciesId}) async {
    final Map<String, dynamic> data = await _client.query(
      kDetailQuery,
      variables: <String, dynamic>{
        'id': pokemonId,
        'speciesId': speciesId ?? pokemonId,
      },
    );

    final List<dynamic> nodes =
        (data['pokemon'] as List<dynamic>?) ?? const <dynamic>[];
    if (nodes.isEmpty) return null;
    final Map<String, dynamic> node = nodes.first as Map<String, dynamic>;
    final Map<String, dynamic> species =
        (node['pokemonspecy'] as Map<String, dynamic>?) ??
        const <String, dynamic>{};

    final ({List<PokemonMove> moves, String? versionGroup}) moveResult =
        await _fetchMoves(pokemonId);
    final List<EvolutionNode> evolution = await fetchEvolution(
      (species['evolution_chain_id'] as num?)?.toInt(),
    );

    return PokemonDto.fromDetailPayload(
      node: node,
      species: species,
      variants: (data['variants'] as List<dynamic>?) ?? const <dynamic>[],
      moves: moveResult.moves,
      evolution: evolution,
      matchups: const <String, double>{},
      versionGroup: moveResult.versionGroup,
      evolutionChainId: (species['evolution_chain_id'] as num?)?.toInt(),
    );
  }

  Future<({List<PokemonMove> moves, String? versionGroup})> _fetchMoves(
    int pokemonId,
  ) async {
    int? versionGroupId;
    String? versionGroupName;
    try {
      final Map<String, dynamic> latest = await _client.query(
        kLatestVersionGroupQuery,
        variables: <String, dynamic>{'id': pokemonId},
      );
      final List<dynamic> rows =
          (latest['pokemonmove'] as List<dynamic>?) ?? const <dynamic>[];
      if (rows.isNotEmpty) {
        final Map<String, dynamic> row = rows.first as Map<String, dynamic>;
        versionGroupId = (row['version_group_id'] as num?)?.toInt();
        versionGroupName =
            (row['versiongroup'] as Map<String, dynamic>?)?['name'] as String?;
      }
    } on Object {
      // Sin version group no se muestran movimientos, el resto del detalle sigue siendo útil
    }

    if (versionGroupId == null) {
      return (moves: const <PokemonMove>[], versionGroup: null);
    }

    try {
      final Map<String, dynamic> data = await _client.query(
        kMovesQuery,
        variables: <String, dynamic>{
          'id': pokemonId,
          'versionGroupId': versionGroupId,
          'limit': 240,
        },
      );
      final List<dynamic> rows =
          (data['pokemonmove'] as List<dynamic>?) ?? const <dynamic>[];
      return (moves: parseMoves(rows), versionGroup: versionGroupName);
    } on Object {
      return (moves: const <PokemonMove>[], versionGroup: versionGroupName);
    }
  }

  Future<List<EvolutionNode>> fetchEvolution(int? chainId) async {
    if (chainId == null || chainId == 0) return <EvolutionNode>[];
    try {
      final Map<String, dynamic> data = await _client.query(
        kEvolutionQuery,
        variables: <String, dynamic>{'chainId': chainId},
      );
      final List<dynamic> rows =
          (data['pokemonspecies'] as List<dynamic>?) ?? const <dynamic>[];
      return buildEvolutionForest(rows);
    } on Object {
      return <EvolutionNode>[];
    }
  }

  /// Nombre del último *version group* con movimientos (para mostrarlo)
  Future<String?> latestVersionGroupName(int pokemonId) async {
    try {
      final Map<String, dynamic> latest = await _client.query(
        kLatestVersionGroupQuery,
        variables: <String, dynamic>{'id': pokemonId},
      );
      final List<dynamic> rows =
          (latest['pokemonmove'] as List<dynamic>?) ?? const <dynamic>[];
      if (rows.isEmpty) return null;
      return (rows.first['versiongroup'] as Map<String, dynamic>?)?['name']
          as String?;
    } on Object {
      return null;
    }
  }

  /// Obtiene Pokémon concretos (para restaurar filas alteradas localmente)
  Future<List<PokemonDto>> fetchCatalogByIds(List<int> ids) async {
    if (ids.isEmpty) return const <PokemonDto>[];
    final Map<String, dynamic> data = await _client.query(
      kPokemonByIdsQuery,
      variables: <String, dynamic>{'ids': ids},
    );
    final List<dynamic> nodes =
        (data['pokemon'] as List<dynamic>?) ?? const <dynamic>[];
    return nodes
        .whereType<Map<String, dynamic>>()
        .map(PokemonDto.fromCatalogNode)
        .toList(growable: false);
  }

  /// Tabla de eficacia entre tipos
  Future<List<Map<String, Object?>>> fetchTypeEfficacy() async {
    final Map<String, dynamic> data = await _client.query(kTypeEfficacyQuery);
    final List<dynamic> rows =
        (data['typeefficacy'] as List<dynamic>?) ?? const <dynamic>[];
    return rows
        .whereType<Map<String, dynamic>>()
        .map((Map<String, dynamic> row) {
          final Map<String, dynamic> damage =
              (row['type'] as Map<String, dynamic>?) ??
              const <String, dynamic>{};
          final Map<String, dynamic> target =
              (row['TypeByTargetTypeId'] as Map<String, dynamic>?) ??
              const <String, dynamic>{};
          return <String, Object?>{
            'damage_type': '${damage['name']}',
            'target_type': '${target['name']}',
            'factor': (row['damage_factor'] as num?)?.toInt() ?? 100,
          };
        })
        .toList(growable: false);
  }

  /// Comprueba la disponibilidad real del servicio
  Future<bool> ping() => _client.ping();
}
