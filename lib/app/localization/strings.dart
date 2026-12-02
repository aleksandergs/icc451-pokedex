/// Textos de la App
abstract final class AppStrings {
  static const String appTitle = 'Pokédex';

  static const String online = 'En línea';
  static const String offline = 'Sin conexión';

  static const String serviceUnavailable = 'Servicio no disponible';
  static const String checking = 'Comprobando conexión…';

  static const String syncing = 'Sincronizando…';
  static const String syncFailed = 'Última sincronización incompleta';

  static const String simulateOutage = 'Simular caída del servicio';

  static const String refresh = 'Actualizar';
  static const String emptyCatalogTitle = 'Aún no hay Pokémon';
  static const String emptyCatalogMessage =
      'Conéctate a Internet para descargar el catálogo';
  static const String errorTitle = 'No se pudo actualizar';
  static const String errorService =
      'El servicio no respondió. Se muestran los datos guardados';
  static const String errorOffline =
      'No hay conexión. Se muestran los datos guardados';
  static const String errorLocal = 'No se pudo leer la base de datos local';
  static const String errorTimeout =
      'El servicio tardó demasiado en responder. Se muestran los datos guardados';
  static const String retry = 'Reintentar';

  /// Sin datos por filtros (no por error)
  static const String noResultsTitle = 'Sin resultados';
  static const String noResultsMessage =
      'Ningún Pokémon de los descargados cumple los filtros actuales';
  static const String filters = "Filtros";
  static const String clearFilters = 'Limpiar filtros';
  static const String searchMore = 'Buscar más';
  static const String filtersAndSort = 'Filtros y orden';
  static const String applyFilters = 'Aplicar';
  static const String sortBy = 'Ordenar por';
  static const String sortDexAsc = 'Número de Pokedex ascendente';
  static const String sortDexDesc = 'Número de Pokedex descendente';
  static const String sortNameAsc = 'Nombre A-Z';
  static const String sortNameDesc = 'Nombre Z-A';
  static const String sortTotalStats = 'Estadísticas totales';
  static const String searchHint = 'Buscar Pokémon';

  static const String types = 'Tipos';
  static const String generations = 'Generaciones';
  static const String generation = 'Generación';

  static const String darkMode = 'Modo Oscuro';
  static const String lightMode = 'Modo Claro';

  static const String gridView = "Vista de Grid";
  static const String listView = "Vista de Lista";

  static const String clearCache = 'Borrar caché';
  static const String clearCacheTitle = 'Borrar caché';
  static const String clearCacheMessage =
      'Se eliminará la lista de Pokémon guardada localmente y se volverá a descargar desde la red.';
  static const String clearCacheConfirm = 'Borrar';
  static const String cancel = 'Cancelar';
  static const String cacheCleared = 'Caché eliminada';
  static const String endOfCatalog = 'No hay más Pokémon';
  static const String loadMore = 'Cargar más';

  static String catalogCoverage(int local, int? remote) => remote == null
      ? catalogLocalCoverage(local)
      : '$local de $remote Pokémon descargados';

  static String catalogLocalCoverage(int local) => '$local Pokémon en local';

  static String coverageWithFreshness(
    int local,
    int? remote,
    String? time, {
    bool isOnline = true,
  }) {
    final String counts = isOnline
        ? catalogCoverage(local, remote)
        : catalogLocalCoverage(local);
    return time == null ? counts : '$counts · $time';
  }

  static const String downloadAll = 'Descargar catálogo completo';

  static const String favoritesTab = 'Favoritos';
  static const String catalogTab = 'Pokédex';
  static const String addFavorite = 'Agregar a favoritos';
  static const String removeFavorite = 'Quitar de favoritos';
  static const String favoritesEmptyTitle = 'Todavía no hay favoritos';
  static const String favoritesEmptyMessage =
      'Toca el corazón de un Pokémon en el catálogo para guardarlo aquí. '
      'Funciona sin conexión.';

  static const String imageUnavailable = 'Imagen no disponible';
}
