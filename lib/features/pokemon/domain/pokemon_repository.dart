import '../../../core/errors/failure.dart';
import 'catalog_filter.dart';
import 'filter_options.dart';
import 'pokemon.dart';

/// Tamaño de página del catalogo: es lo que ve el usuario en pantalla
const int catalogPageSize = 25;

/// Tamaño del lote con que se descarga el indice del catalogo
const int catalogIndexBatchSize = 200;

/// Cobertura del catálogo local frente al total publicado por PokeAPI
class CatalogCoverage {
  const CatalogCoverage({required this.local, this.remote, this.lastSync});

  /// Filas del catálogo almacenadas localmente
  final int local;

  /// Total publicado por el remoto; `null` si aún no se conoce (offline)
  final int? remote;

  /// Última sincronización registrada del recurso
  final DateTime? lastSync;

  bool get isComplete => remote != null && remote! > 0 && local >= remote!;

  bool get isPartial => !isComplete;
}

/// Resultado de cargar una pagina del catalogo.
class CatalogPageResult {
  const CatalogPageResult({
    required this.items,
    required this.hasMore,
    this.error,
    this.coverage = const CatalogCoverage(local: 0),
  });

  final List<PokemonSummary> items;

  /// Indica si hay mas Pokemon por cargar: quedan filas locales fuera de la
  /// ventana devuelta o páginas del remoto sin indexar
  final bool hasMore;

  /// Error remoto no fatal: la página local se devuelve igualmente
  final AppFailure? error;

  /// Cuánto del catálogo remoto está disponible localmente
  final CatalogCoverage coverage;
}

abstract class PokemonRepository {
  /// Observa el PokemonDetail de un Pokémon, `null` si aún no está en la base local
  Stream<PokemonDetail?> watchDetail(int pokemonId);

  /// Observa un resumen puntual (usado por la pantalla de detalle mientras llega el detalle completo)
  Stream<PokemonSummary?> watchSummary(int pokemonId);

  /// Tipos del catálogo con cuántos Pokémon locales los cumplen
  Future<List<PokeTypeOption>> availableTypes();

  /// Generaciones con cuántos Pokémon locales las cumplen
  Future<List<GenerationOption>> availableGenerations();

  /// Habilidades presentes en el catálogo local, con cuántos Pokémon las
  /// cumplen, de más a menos común
  Future<List<AbilityOption>> availableAbilities();

  /// Descarga y persiste el detalle de un Pokémon
  Future<void> syncDetail(int pokemonId);

  /// Detecta alteraciones locales y restaura desde PokeAPI
  Future<List<int>> verifyIntegrity({Iterable<int>? pokemonIds});

  /// Carga una pagina del catalogo respetando el orden offline-first: la base
  /// local es la fuente de verdad (`filter` decide búsqueda, tipos,
  /// generaciones y orden) y el remoto solo alimenta el indice local, que
  /// es un conjunto independiente del filtro activo.
  Future<CatalogPageResult> loadCatalogPage(
    CatalogFilter filter, {
    required int offset,
    required int limit,
    bool allowRemote = true,
    String languageCode = 'es',
  });

  /// Sincroniza el indice del catálogo (remoto → local) en lotes de
  Future<int> syncCatalogIndex({int batches = 1, bool repair = false});

  /// Elimina el catalogo local para poder probar la descarga desde cero.
  Future<void> clearCatalog();
}
