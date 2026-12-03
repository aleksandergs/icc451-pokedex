import 'package:flutter/foundation.dart';
import 'package:icc451_pokedex/core/network/graphql_client.dart';
import 'package:icc451_pokedex/core/sync/retry_policy.dart';

import '../../../core/database/database.dart';
import '../../../core/errors/failure.dart';

import '../../../core/network/pokeapi_queries.dart';
import '../domain/catalog_filter.dart';
import '../domain/filter_options.dart';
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

  /// Si la consulta del total ya falló en esta sesión: evita reintentarla en
  /// cada lectura de página cuando el servicio está caído
  bool _remoteTotalFailed = false;

  /// Hora de la última sincronización del catálogo, en milisegundos. Se mantiene
  /// en memoria para no volver a leerla en cada página y se expone en la cobertura
  int? _lastSyncMillis;

  /// Sincronización del índice en curso. Pulsar "sincronizar" varias veces (o el sondeo mientras
  ///  la descarga completa corre) devuelve la misma operación en lugar de lanzar descargas solapadas
  Future<({int rows, AppFailure? failure})>? _runningIndexSync;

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
  Future<List<PokeTypeOption>> availableTypes() async {
    final Map<String, int> counts = await local.typeCounts();
    return <PokeTypeOption>[
      for (final PokeType type in kPokemonTypeCatalog)
        PokeTypeOption(type: type, localCount: counts[type.name] ?? 0),
    ];
  }

  @override
  Future<List<GenerationOption>> availableGenerations() async {
    final Map<int, int> counts = await local.generationCounts();
    return <GenerationOption>[
      for (final int generation in kPokemonGenerationCatalog)
        GenerationOption(
          generation: generation,
          localCount: counts[generation] ?? 0,
        ),
    ];
  }

  @override
  Future<List<AbilityOption>> availableAbilities() => local.abilityCounts();

  /// Descarga la tabla de eficacia de tipos la primera vez (necesaria para
  /// calcular los *matchups* del detalle sin red).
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
      /// Sin alteraciones locales solo queda comprobar si el remoto cambió. Si
      /// esa comprobación no se pudo hacer (offline) no se toca la vigencia.
      if (pokemonIds != null && await _verifyRemoteChanges(pokemonIds)) {
        await _markCatalogVerified();
      }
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

    /// La restauración confirmó el catálogo contra el remoto
    await _markCatalogVerified();

    _log('Restaurados ${modified.length} registros alterados');
    return modified;
  }

  /// Refresca la marca de vigencia del catálogo en memoria y en `sync_state`,
  /// sin tocar el cursor de indexación
  Future<void> _markCatalogVerified() async {
    final DateTime now = DateTime.now();
    _lastSyncMillis = now.millisecondsSinceEpoch;
    await local.touchLastSynced(catalogResource, now);

    /// Ya se confirmó que hay servicio: si el total remoto nunca se conoció (seintentó sin red),
    /// se pide aquí para que el indicador pueda mostrar el total en vez de solo lo descargado
    if (_remoteTotalCache == null) {
      _remoteTotalFailed = false;
      await _remoteTotal();
    }
  }

  /// Comprueba si el remoto cambió respecto al hash local para no descargar el
  /// catálogo entero. Devuelve `false` si algún lote no se pudo comprobar
  Future<bool> _verifyRemoteChanges(Iterable<int> ids) async {
    final List<int> targets = ids.toList(growable: false);
    bool allVerified = true;

    for (int i = 0; i < targets.length; i += 50) {
      final List<int> chunk = targets.skip(i).take(50).toList(growable: false);

      final Map<int, String> storedHashes = <int, String>{};
      for (final int id in chunk) {
        final String? stored = await local.storedHash(id);
        if (stored != null) storedHashes[id] = stored;
      }
      if (storedHashes.isEmpty) continue;

      try {
        final List<PokemonDto> remoteRows = await remote.fetchCatalogByIds(
          chunk,
        );
        final List<PokemonDto> changed = remoteRows
            .where(
              (PokemonDto dto) => contentHashOf(dto) != storedHashes[dto.id],
            )
            .toList(growable: false);
        if (changed.isEmpty) continue;

        await database.writeTransaction(
          () => local.upsertSummaries(changed, notify: false),
        );
        _log('Remoto actualizado: ${changed.map((PokemonDto d) => d.id)}');
      } on Object catch (error) {
        allVerified = false;
        _log('No se pudo verificar el lote ${chunk.first}-$chunk.last: $error');
      }
    }

    return allVerified;
  }

  @override
  Future<CatalogPageResult> loadCatalogPage(
    CatalogFilter filter, {
    required int offset,
    required int limit,
    bool allowRemote = true,
    String languageCode = 'es',
  }) async {
    await _ensureSession();

    /// El indice no depende del filtro: basta un lote por lectura, se aplique
    /// el orden que se aplique. Antes se pedían hasta cinco páginas de 25 para
    /// "buscar candidatos" con filtros restrictivos
    final AppFailure? failure = allowRemote
        ? (await _indexSync(batches: 1)).failure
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
  Future<int> syncCatalogIndex({int batches = 1, bool repair = false}) async {
    final ({int rows, AppFailure? failure}) result = await _indexSync(
      batches: batches,
      repair: repair,

      /// Un pedido explícito vuelve a intentar el total remoto aunque haya fallado antes en esta sesión
      refreshTotal: true,
    );

    /// El fallo se propaga. Antes se devolvía 0 filas y quien llamaba
    /// interpretaba "ya está todo descargado": una descarga rota era
    /// indistinguible de una descarga terminada y el usuario no veía nada
    final AppFailure? failure = result.failure;
    if (failure != null) throw failure;
    return result.rows;
  }

  /// Punto único de entrada a la ingesta del índice: si ya hay una en curso se
  /// devuelve esa misma, para que la lectura de una página y la descarga
  /// completa no compitan por el cursor
  Future<({int rows, AppFailure? failure})> _indexSync({
    required int batches,
    bool repair = false,
    bool refreshTotal = false,
  }) {
    final Future<({int rows, AppFailure? failure})>? running = _runningIndexSync;
    if (running != null) return running;

    final Future<({int rows, AppFailure? failure})> task = _runIndexSync(
      batches,
      repair: repair,
      refreshTotal: refreshTotal,
    );
    _runningIndexSync = task.whenComplete(() => _runningIndexSync = null);
    return _runningIndexSync!;
  }

  Future<({int rows, AppFailure? failure})> _runIndexSync(
    int batches, {
    bool repair = false,
    bool refreshTotal = false,
  }) async {
    await _ensureSession();

    if (refreshTotal) _remoteTotalFailed = false;

    /// Se pide explícitamente porque con el índice ya completo no se descarga
    /// ningún lote y el indicador necesita el total para decir "x de n"
    final int? total = await _remoteTotal();

    int rows = 0;
    AppFailure? failure;
    for (int i = 0; i < batches; i++) {
      final ({int rows, AppFailure? failure}) batch = await _syncIndexBatch();
      rows += batch.rows;
      failure = batch.failure;
      if (failure != null) {
        _log('Fallo en la sincronización del índice: $failure');
        break;
      }
    }

    /// Reparación a petición del usuario: si el cursor está agotado pero el
    /// catálogo local no llega al total remoto, se vuelve a empezar. Sin esto
    /// "descargar todo" no hacía nada en una base con un hueco
    if (repair && failure == null && rows == 0 && _remoteExhausted) {
      if (await _repairIndex(total)) {
        final ({int rows, AppFailure? failure}) batch =
            await _syncIndexBatch();
        rows += batch.rows;
        failure = batch.failure;
      }
    }

    if (rows > 0) {
      _log('Índice sincronizado: $rows filas nuevas o actualizadas');
    }
    return (rows: rows, failure: failure);
  }

  /// Devuelve el cursor al principio y lo persiste. `true` si había algo que
  /// reparar; `false` si el catálogo local ya está completo
  Future<bool> _repairIndex(int? total) async {
    final int cached = await local.countLocal();
    if (total == null || cached >= total) return false;

    _log('Hueco en el índice: $cached de $total. Se reindexa desde el principio');
    _remoteCursor = 0;
    _remoteExhausted = false;
    await _saveCacheState();
    return true;
  }

  /// Restaura el estado de ingesta guardado en `sync_state`: tras reiniciar la
  /// app se sigue bajando desde donde quedó en vez de re-descargar todo
  Future<void> _ensureSession() async {
    if (_sessionLoaded) return;
    final SyncStateData? row = await local.syncState(catalogResource);
    _remoteCursor = int.tryParse(row?.nextPage ?? '') ?? 0;
    _remoteExhausted = row?.status == _statusExhausted;
    _lastSyncMillis = row?.lastSyncedAt;
    _sessionLoaded = true;
  }

  /// Total publicado por el remoto (una sola petición por sesión). Sirve para saber
  /// cuándo el cursor llegó al final y para informar la cobertura del catálogo local
  Future<int?> _remoteTotal() async {
    if (_remoteTotalCache != null) return _remoteTotalCache;

    /// Si ya falló en esta sesión no se reintenta en cada página: el estado del
    /// servicio lo recupera el monitor de conectividad, no esta llamada.
    if (_remoteTotalFailed) return null;

    try {
      _remoteTotalCache = await remote.catalogTotal();
    } on AppFailure catch (error) {
      _remoteTotalFailed = true;
      _log('Total remoto no disponible: $error');
      return null;
    } on Object catch (error) {
      _remoteTotalFailed = true;
      _log('Total remoto no disponible: $error');
      return null;
    }

    return _remoteTotalCache;
  }

  /// Descarga y persiste **un lote** del índice del catálogo.
  /// El cursor sólo avanza cuando la escritura ya se confirmó, así una
  /// interrupción se reanuda donde quedó, sin duplicar ni dejar huecos
  Future<({int rows, AppFailure? failure})> _syncIndexBatch() async {
    if (_remoteExhausted) return (rows: 0, failure: null);

    try {
      final List<PokemonDto> items = await remote.fetchCatalogIndex(
        limit: catalogIndexBatchSize,
        offset: _remoteCursor,
      );
      if (items.isEmpty) {
        _remoteExhausted = true;
        await _saveCacheState();
        return (rows: 0, failure: null);
      }

      await database.writeTransaction(() => local.upsertSummaries(items));
      _remoteCursor += items.length;

      if (items.length < catalogIndexBatchSize) {
        _remoteExhausted = true;
      } else {
        final int? total = await _remoteTotal();
        if (total != null && _remoteCursor >= total) _remoteExhausted = true;
      }
      await _saveCacheState();

      _log('Índice: $_remoteCursor filas');
      return (rows: items.length, failure: null);
    } on AppFailure catch (failure) {
      return (rows: 0, failure: failure);
    } on Object catch (error) {
      _log('Índice: error inesperado: $error');
      return (
        rows: 0,
        failure: AppFailure(FailureType.responseError, message: '$error'),
      );
    }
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
    final int localMatches = await local.countCatalog(filter);

    /// `true` si la ventana vino completa, si quedan filas que cumplen el
    /// filtro fuera de ella o si el remoto todavía tiene lotes sin indexar.
    final bool hasMore =
        items.length >= limit ||
        offset + items.length < localMatches ||
        (allowRemote && !_remoteExhausted);

    /// Sin red no se intenta pedir el total: se usa el que ya se conozca (o
    /// `null`, y el indicador dice "x descargados").
    final int? remoteTotal = allowRemote
        ? await _remoteTotal()
        : _remoteTotalCache;

    return CatalogPageResult(
      items: items,
      hasMore: hasMore,
      error: error,
      coverage: CatalogCoverage(
        local: await local.countLocal(),
        remote: remoteTotal,
        lastSync: _lastSyncAt,
      ),
    );
  }

  DateTime? get _lastSyncAt => _lastSyncMillis == null
      ? null
      : DateTime.fromMillisecondsSinceEpoch(_lastSyncMillis!);

  /// Guarda el avance de la ingesta remota y cuántos Pokémon hay en caché
  Future<void> _saveCacheState() async {
    final int cached = await local.countLocal();
    final DateTime now = DateTime.now();
    _lastSyncMillis = now.millisecondsSinceEpoch;

    await local.saveSyncState(
      resource: catalogResource,
      lastSyncedAt: now,
      status: _remoteExhausted ? _statusExhausted : _statusCached,
      nextPage: '$_remoteCursor',
      message: '$cached Pokemons en cache',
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
    _remoteTotalFailed = false;
    _lastSyncMillis = null;
    await local.clearCatalog();
  }

  void _log(String message) => debugPrint('[Pokedex][sync] $message');
}
