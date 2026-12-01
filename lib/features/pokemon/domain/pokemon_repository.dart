import '../../../core/errors/failure.dart';
import 'catalog_filter.dart';
import 'pokemon.dart';

/// Tamaño de página del catalogo.
const int catalogPageSize = 25;

/// Resultado de cargar una pagina del catalogo.
class CatalogPageResult {
  const CatalogPageResult({
    required this.items,
    required this.hasMore,
    this.error,
  });

  final List<PokemonSummary> items;

  /// Indica si hay mas Pokemon por cargar (locales o remotos).
  final bool hasMore;

  /// Error remoto no fatal: la página local se devuelve igualmente.
  final AppFailure? error;
}

abstract class PokemonRepository {
  /// Observa el PokemonDetail de un Pokémon, `null` si aún no está en la base local.
  Stream<PokemonDetail?> watchDetail(int pokemonId);

  /// Observa un resumen puntual (usado por la pantalla de detalle mientras llega el detalle completo).
  Stream<PokemonSummary?> watchSummary(int pokemonId);

  /// Tipos disponibles en el catálogo local (para los filtros).
  Future<List<PokeType>> availableTypes();

  /// Generaciones disponibles en el catálogo local.
  Future<List<int>> availableGenerations();

  /// Descarga y persiste el detalle de un Pokémon
  Future<void> syncDetail(int pokemonId);

  /// Detecta alteraciones locales y restaura desde PokeAPI
  Future<List<int>> verifyIntegrity({Iterable<int>? pokemonIds});

  /// Última sincronización exitosa del catálogo.
  Future<DateTime?> lastCatalogSync();

  /// Pokémon almacenados localmente: lo que el usuario tiene disponible ahora
  /// mismo, con o sin conexión. No es el total de PokeAPI, que va creciendo con
  /// la paginación.
  Future<int> catalogTotal();

  /// Carga una pagina del catalogo respetando el orden offline-first: la base
  /// local es la fuente de verdad (`filter` decide búsqueda, tipos,
  /// generaciones y orden) y el remoto solo alimenta filas nuevas, página a
  /// página. Con filtros activos se descargan páginas remotas extra hasta
  /// tener candidatos suficientes para la página pedida.
  Future<CatalogPageResult> loadCatalogPage(
    CatalogFilter filter, {
    required int offset,
    required int limit,
    bool allowRemote = true,
    bool forceRemote = false,
    String languageCode = 'es',
  });

  /// Elimina el catalogo local para poder probar la descarga desde cero.
  Future<void> clearCatalog();
}
