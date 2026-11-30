import '../../../core/database/database.dart';
import '../../../core/errors/failure.dart';

import '../domain/pokemon.dart';
import '../domain/pokemon_repository.dart';
import 'pokemon_local_datasource.dart';
import 'pokemon_remote_datasource.dart';
import 'pokemon_dto.dart';

/// Implementacion del repositorio offline-first: la base local es la fuente
/// de verdad y el servicio remoto la alimenta pagina a pagina.
class PokemonRepositoryImpl implements PokemonRepository {
  PokemonRepositoryImpl({
    required this.local,
    required this.remote,
    required this.database,
  });

  final PokemonLocalDataSource local;
  final PokemonRemoteDataSource remote;
  final AppDatabase database;

  static const String catalogResource = 'pokedex';

  /// Offsets de pagina ya revalidados contra el remoto durante esta sesión.
  final Set<int> _revalidatedOffsets = <int>{};

  @override
  Future<CatalogPageResult> loadCatalogPage({
    required int offset,
    required int limit,
    bool allowRemote = true,
    bool forceRemote = false,
  }) async {
    final bool revalidate =
        allowRemote && (forceRemote || !_revalidatedOffsets.contains(offset));

    if (revalidate) {
      try {
        await _downloadPage(offset: offset, limit: limit);
        _revalidatedOffsets.add(offset);
        await _saveCacheState();
      } on AppFailure catch (failure) {
        /// Sin red o el servicio falló: se devuelve lo que haya en local.
        return _localPage(offset: offset, limit: limit, error: failure);
      }
    }

    return _localPage(offset: offset, limit: limit);
  }

  @override
  Future<void> clearCatalog() async {
    _revalidatedOffsets.clear();
    await local.clearCatalog();
  }

  /// Lee la página desde local (fuente de verdad) y calcula si hay mas.
  Future<CatalogPageResult> _localPage({
    required int offset,
    required int limit,
    AppFailure? error,
  }) async {
    final List<PokemonSummary> items = await local.queryCatalog(
      offset: offset,
      limit: limit,
    );
    final int localTotal = await local.countLocal();

    /// `true` si la página vino completa (puede haber mas) o si quedan filas
    /// guardadas por debajo del offset pedido.
    return CatalogPageResult(
      items: items,
      hasMore: items.length >= limit || offset + items.length < localTotal,
      error: error,
    );
  }

  Future<List<PokemonDto>> _downloadPage({
    required int offset,
    required int limit,
  }) async {
    final List<PokemonDto> items = await remote.fetchCatalogPage(
      limit: limit,
      offset: offset,
    );
    if (items.isEmpty) return items;

    await database.writeTransaction(() => local.upsertSummaries(items));
    return items;
  }

  Future<void> _saveCacheState() async {
    final int cached = await local.countLocal();

    await local.saveSyncState(
      resource: catalogResource,
      lastSyncedAt: DateTime.now(),
      status: 'cached',
      message: '$cached Pokemons en cache',
    );
  }
}
