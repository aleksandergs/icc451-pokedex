import '../../../core/errors/failure.dart';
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
  /// Carga una pagina del catalogo respetando el orden offline-first: siempre se lee de la base local, pero si hay red la página se
  /// re-descarga del remoto la primera vez que se pide en la sesion, porque no hay forma de saber si los datos remotos cambiaron.
  Future<CatalogPageResult> loadCatalogPage({
    required int offset,
    required int limit,
    bool allowRemote = true,
    bool forceRemote = false,
  });

  /// Elimina el catalogo local para poder probar la descarga desde cero.
  Future<void> clearCatalog();
}
