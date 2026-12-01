import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:icc451_pokedex/core/network/graphql_client.dart';
import 'package:icc451_pokedex/core/sync/retry_policy.dart';

import '../../../core/database/database.dart';
import '../../../core/errors/failure.dart';

import '../../../core/network/pokeapi_queries.dart';
import '../domain/catalog_filter.dart';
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
    required this.client,
    this.retry = const RetryPolicy(),
  });

  final PokemonLocalDataSource local;
  final PokemonRemoteDataSource remote;
  final AppDatabase database;
  final GraphQlClient client;
  final RetryPolicy retry;

  static const String catalogResource = 'pokedex';
  static const String _statusCached = 'cached';
  static const String _statusExhausted = 'exhausted';

  /// Offset remoto de la siguiente página a descargar. Las páginas se piden
  /// siempre en orden de Pokédex, así que es un contador monótono e
  /// independiente de los filtros (que se aplican en local). Se persiste en
  /// `sync_state.next_page` para no volver a bajar lo ya guardado al reiniciar.
  int _remoteCursor = 0;

  /// `true` cuando el remoto ya no tiene más páginas.
  bool _remoteExhausted = false;

  /// Si ya se leyó el cursor persistido en esta sesión.
  bool _sessionLoaded = false;

  /// Total publicado por el remoto, cacheado durante la sesión.
  int? _remoteTotalCache;

  @override
  Stream<PokemonSummary?> watchSummary(int pokemonId) async* {
    yield await local.summaryOf(pokemonId);
    await for (final int _ in database.changes) {
      yield await local.summaryOf(pokemonId);
    }
  }

  @override
  Stream<PokemonDetail?> watchDetail(int pokemonId) async* {
    yield await local.detailOf(pokemonId);
    await for (final int _ in database.changes) {
      yield await local.detailOf(pokemonId);
    }
  }

  @override
  Future<List<PokeType>> availableTypes() => local.availableTypes();

  @override
  Future<List<int>> availableGenerations() => local.availableGenerations();

  @override
  Future<DateTime?> lastCatalogSync() async {
    final DateTime? fromMetadata = await local.lastSuccess(catalogResource);
    if (fromMetadata != null) return fromMetadata;
    final QueryRow row = await database
        .customSelect(
          'SELECT MAX(updated_at) AS last FROM pokemon',
          readsFrom: <ResultSetImplementation<HasResultSet, dynamic>>{
            database.pokemon,
          },
        )
        .getSingle();
    final int? millis = row.readNullable<int>('last');
    return millis == null || millis == 0
        ? null
        : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  /// Pokémon almacenados localmente (`sync_state.next_page` es el cursor del
  /// remoto, no el total, así que se cuenta la tabla).
  @override
  Future<int> catalogTotal() => local.countLocal();

  Future<void> _syncEfficacyTableIfNeeded() async {
    if (await local.efficacyCount() > 0) return;
    try {
      final List<Map<String, Object?>> rows = await retry.run(
        () => remote.fetchTypeEfficacy(),
      );
      if (rows.isNotEmpty) await local.saveTypeEfficacy(rows);
    } on Object catch (error) {
      _log('Tabla de eficacia no disponible: $error');
    }
  }

  @override
  Future<void> syncDetail(int pokemonId) async {
    await _syncEfficacyTableIfNeeded();
    final PokemonSummary? cached = await local.summaryOf(pokemonId);
    final PokemonDto? dto = await retry.run(
      () => remote.fetchDetail(pokemonId, speciesId: cached?.speciesId),
    );
    if (dto == null) return;

    /// Los `matchups` no se persisten: `local.detailOf` los recalcula con la
    /// tabla local de eficacia, así el detalle funciona offline y no hay datos
    /// duplicados; además `upsertDetail` ya los ignoraría.
    await local.upsertDetail(dto.copyWith(detailSynced: true));

    await local.saveSyncState(
      resource: 'detail_$pokemonId',
      lastSyncedAt: DateTime.now(),
      status: 'completed',
    );
    _log('Detalle sincronizado: $pokemonId');
  }

  @override
  Future<List<int>> verifyIntegrity({Iterable<int>? pokemonIds}) async {
    final List<int> modified = await local.idsWithModifiedContent(
      ids: pokemonIds,
    );
    if (modified.isEmpty) {
      if (pokemonIds != null) await _verifyRemoteChanges(pokemonIds);
      return <int>[];
    }

    for (int i = 0; i < modified.length; i += 50) {
      final List<int> chunk = modified.skip(i).take(50).toList(growable: false);
      final List<PokemonDto> restored = await retry.run(() async {
        final Map<String, dynamic> data = await client.query(
          kPokemonByIdsQuery,
          variables: <String, dynamic>{'ids': chunk},
        );
        final List<dynamic> nodes =
            (data['pokemon'] as List<dynamic>?) ?? const <dynamic>[];
        return nodes
            .whereType<Map<String, dynamic>>()
            .map(PokemonDto.fromCatalogNode)
            .toList(growable: false);
      });

      if (restored.isEmpty) continue;
      await database.writeTransaction(
        () => local.upsertSummaries(restored, notify: false),
      );
    }

    await local.saveSyncState(
      resource: 'integrity',
      lastSyncedAt: DateTime.now(),
      status: 'restored',
      message: modified.join(','),
    );
    _log('Restaurados ${modified.length} registros alterados');
    return modified;
  }

  /// Comprueba si el remoto cambió respecto al hash local, Pokémon a Pokémon, para no descargar el catálogo entero.
  Future<void> _verifyRemoteChanges(Iterable<int> ids) async {
    for (final int id in ids) {
      final String? stored = await local.storedHash(id);
      if (stored == null) continue;
      try {
        final List<PokemonDto> remoteRows = await remote.fetchCatalogByIds(
          <int>[id],
        );
        if (remoteRows.isEmpty) continue;
        if (contentHashOf(remoteRows.first) != stored) {
          await database.writeTransaction(
            () => local.upsertSummaries(<PokemonDto>[
              remoteRows.first,
            ], notify: false),
          );
          _log('Remoto actualizado: $id');
        }
      } on Object catch (error) {
        _log('No se pudo verificar $id: $error');
      }
    }
  }

  @override
  Future<CatalogPageResult> loadCatalogPage(
    CatalogFilter filter, {
    required int offset,
    required int limit,
    bool allowRemote = true,
    bool forceRemote = false,
    String languageCode = 'es',
  }) async {
    await _ensureSession();

    /// Un refresco desde la primera página reinicia la ingesta remota para que
    /// las páginas se vuelvan a descargar.
    if (forceRemote && offset == 0) await _resetRemoteSession();

    final AppFailure? failure = allowRemote
        ? await _fillCandidates(filter, offset: offset, limit: limit)
        : null;

    return _localPage(
      filter,
      offset: offset,
      limit: limit,
      error: failure,
      allowRemote: allowRemote,
      languageCode: languageCode,
    );
  }

  @override
  Future<void> clearCatalog() async {
    /// `clearCatalog` borra también la fila de `sync_state`, así que el cursor
    /// persistido desaparece con él.
    _remoteCursor = 0;
    _remoteExhausted = false;
    _sessionLoaded = true;
    _remoteTotalCache = null;
    await local.clearCatalog();
  }

  /// Restaura el estado de ingesta guardado en `sync_state`: tras reiniciar la
  /// app seguimos bajando desde donde nos quedamos en vez de re-descargar todo.
  Future<void> _ensureSession() async {
    if (_sessionLoaded) return;
    final SyncStateData? row = await local.syncState(catalogResource);
    _remoteCursor = int.tryParse(row?.nextPage ?? '') ?? 0;
    _remoteExhausted = row?.status == _statusExhausted;
    _sessionLoaded = true;
  }

  Future<void> _resetRemoteSession() async {
    _remoteCursor = 0;
    _remoteExhausted = false;
    _sessionLoaded = true;
    await _saveCacheState();
  }

  /// Total publicado por el remoto (una sola petición por sesión). Sirve para
  /// saber que el cursor llegó al final sin pedir una página vacía extra.
  Future<int?> _remoteTotal() async {
    if (_remoteTotalCache != null) return _remoteTotalCache;
    try {
      _remoteTotalCache = await remote.catalogTotal();
    } on AppFailure catch (error) {
      _log('Total remoto no disponible: $error');
      return null;
    }
    return _remoteTotalCache;
  }

  /// Descarga páginas remotas (siempre en orden de Pokédex) hasta tener
  /// candidatos suficientes para la página pedida: con filtros u otro orden se
  /// necesitan más filas locales que el tamaño de una página, así que se piden
  /// de a poco y con un tope por llamada para no bloquear la interfaz.
  Future<AppFailure?> _fillCandidates(
    CatalogFilter filter, {
    required int offset,
    required int limit,
  }) async {
    const int maxDownloadsPerCall = 5;
    final int target = offset + limit;

    for (int attempt = 0; attempt < maxDownloadsPerCall; attempt++) {
      if (_remoteExhausted) return null;

      /// Ya se cubrieron las primeras `target` filas remotas de la sesión; sólo
      /// se sigue descargando si el filtro todavía no tiene resultados suficientes.
      if (_remoteCursor >= target) {
        final int matched = await local.countCatalog(filter);
        if (matched >= target) return null;
      }

      try {
        final List<PokemonDto> items = await remote.fetchCatalogPage(
          limit: catalogPageSize,
          offset: _remoteCursor,
        );
        if (items.isEmpty) {
          _remoteExhausted = true;
          await _saveCacheState();
          return null;
        }

        await database.writeTransaction(() => local.upsertSummaries(items));
        _remoteCursor += items.length;

        if (items.length < catalogPageSize) {
          _remoteExhausted = true;
        } else {
          final int? total = await _remoteTotal();
          if (total != null && _remoteCursor >= total) _remoteExhausted = true;
        }
        await _saveCacheState();
      } on AppFailure catch (failure) {
        return failure;
      }
    }

    return null;
  }

  /// Lee la página desde local (fuente de verdad) y calcula si hay más.
  Future<CatalogPageResult> _localPage(
    CatalogFilter filter, {
    required int offset,
    required int limit,
    AppFailure? error,
    bool allowRemote = true,
    String languageCode = 'es',
  }) async {
    final List<PokemonSummary> items = await local.queryCatalog(
      filter,
      offset: offset,
      limit: limit,
      languageCode: languageCode,
    );
    final int localTotal = await local.countCatalog(filter);

    /// `true` si la página vino completa, si quedan filas locales por debajo
    /// del offset pedido o si el remoto todavía tiene páginas sin descargar.
    final bool hasMore =
        items.length >= limit ||
        offset + items.length < localTotal ||
        (allowRemote && !_remoteExhausted);

    return CatalogPageResult(items: items, hasMore: hasMore, error: error);
  }

  /// Guarda el avance de la ingesta remota y cuántos Pokémon hay en caché.
  Future<void> _saveCacheState() async {
    final int cached = await local.countLocal();

    await local.saveSyncState(
      resource: catalogResource,
      lastSyncedAt: DateTime.now(),
      status: _remoteExhausted ? _statusExhausted : _statusCached,
      nextPage: '$_remoteCursor',
      message: '$cached Pokemons en cache',
    );
  }

  void _log(String message) {
    debugPrint('[Pokedex][sync] $message');
  }
}
