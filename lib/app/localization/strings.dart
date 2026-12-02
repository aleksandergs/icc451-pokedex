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

  static const String detailStats = 'Estadísticas';
  static const String detailAbilities = 'Habilidades';
  static const String detailMatchups = 'Eficacia de tipos';
  static const String detailMetadata = 'Datos';
  static const String detailEvolution = 'Línea evolutiva';
  static const String detailMoves = 'Movimientos';
  static const String detailForms = 'Formas';
  static const String detailFormDefault = 'Forma base';
  static const String detailDescription = 'Descripción';

  static const String detailTotal = 'Total';
  static const String detailHiddenAbility = 'Oculta';
  static const String detailShiny = 'Ver variante shiny';
  static const String detailNormalArtwork = 'Ver arte normal';

  static const String detailWeakTo = 'Débil contra';
  static const String detailResists = 'Resiste';
  static const String detailNoMatchups =
      'La tabla de eficacia se descarga junto con el detalle';

  static const String detailHeight = 'Altura';
  static const String detailWeight = 'Peso';
  static const String detailHabitat = 'Hábitat';
  static const String detailEggGroups = 'Grupos de huevo';
  static const String detailGenus = 'Categoría';
  static const String detailGames = 'Movimientos de';

  static const String detailNotSynced = 'Detalle sin descargar';
  static const String detailNotSyncedMessage =
      'Con conexión se descargan las habilidades, la eficacia, los movimientos '
      'y la línea evolutiva. Los datos básicos ya están guardados y se ven sin red.';
  static const String detailNotLocal =
      'Este Pokémon no está descargado localmente';

  static const String detailMovesEmpty = 'Sin movimientos para este método';
  static const String detailLevel = 'Nv.';
  static const String detailPower = 'Potencia';
  static const String detailPp = 'PP';
  static const String detailAccuracy = 'Precisión';
  static const String detailValueNone = '—';

  static const String moveMethodLevelUp = 'Por nivel';
  static const String moveMethodMachine = 'MT/MO';
  static const String moveMethodTutor = 'Tutor';
  static const String moveMethodEgg = 'Huevo';
  static const String moveMethodOther = 'Otros';

  static String moveMethodLabel(String method) => switch (method) {
    'level-up' => moveMethodLevelUp,
    'machine' => moveMethodMachine,
    'tutor' => moveMethodTutor,
    'egg' => moveMethodEgg,
    _ => moveMethodOther,
  };

  /// Nombre legible de las seis estadísticas base
  static String statLabel(String key) => switch (key) {
    'hp' => 'PS',
    'attack' => 'Ataque',
    'defense' => 'Defensa',
    'special-attack' => 'Ataque Esp.',
    'special-defense' => 'Defensa Esp.',
    'speed' => 'Velocidad',
    _ => key,
  };

  static const String triviaTab = 'Trivia';
  static const String triviaStart = 'Jugar';
  static const String triviaPlayAgain = 'Jugar otra vez';
  static const String triviaPreparing = 'Preparando la partida…';
  static const String triviaWhatIsIt = '¿Quién es este Pokémon?';

  static const String triviaNotEnoughTitle = 'Aún no puedes jugar';
  static String triviaNotEnoughMessage(int minimum) =>
      'La trivia usa solo los Pokémon guardados en el dispositivo. '
      'Necesitas al menos $minimum y ahora hay menos: descarga el catálogo '
      'con conexión y vuelve a intentarlo.';

  static String triviaQuestionOf(int current, int total) =>
      'Pregunta $current de $total';
  static String triviaSeconds(int value) => '$value s';

  static const String triviaScore = 'Puntos';
  static const String triviaStreak = 'Racha';
  static const String triviaAccuracy = 'Aciertos';
  static const String triviaCorrect = '¡Correcto!';
  static const String triviaWrong = 'No era ese';
  static const String triviaTimeUp = 'Se acabó el tiempo';
  static String triviaCorrectAnswer(String label) => 'Era $label';

  static const String triviaNext = 'Siguiente';
  static const String triviaFinish = 'Ver resultado';
  static const String triviaResultTitle = 'Partida terminada';
  static const String triviaBestStreak = 'Mejor racha';

  static const String triviaRanking = 'Mejores partidas';
  static const String triviaRankingEmpty = 'Todavía no hay partidas guardadas';
  static const String triviaAchievements = 'Logros';
  static const String triviaAchievementsEmpty =
      'Aún no has desbloqueado ningún logro';

  static const String triviaUnlockedTitle = 'Logro desbloqueado';
  static const String triviaNewGame = 'Nueva partida';
  static const String triviaError = 'No se pudo cargar la partida';

  static const String settingsTab = 'Ajustes';

  static const String settingsData = 'Datos en el dispositivo';
  static const String settingsDataMessage =
      'La aplicación siempre lee de esta base local: el servicio solo la '
      'mantiene actualizada.';
  static const String settingsRecords = 'Registros guardados';
  static const String settingsLastSync = 'Última sincronización';
  static const String settingsNeverSynced = 'sin sincronizar';

  static const String settingsSyncNow = 'Sincronizar ahora';
  static const String settingsSyncNowDone = 'Catálogo sincronizado';
  static const String settingsDownloadAll = 'Descargar catálogo completo';
  static const String settingsDownloading = 'Descargando catálogo…';

  static const String settingsIntegrity = 'Integridad de los datos';
  static const String settingsIntegrityMessage =
      'Compara cada fila con el hash guardado y restaura desde el servicio las '
      'que se hayan alterado por fuera de la aplicación. Los favoritos, el '
      'ranking y los logros no se tocan.';
  static const String settingsCheckIntegrity = 'Comprobar ahora';
  static const String settingsIntegrityClean = 'Todo coincide con lo guardado';
  static String settingsIntegrityRestored(int count) =>
      count == 1 ? '1 registro restaurado' : '$count registros restaurados';

  static const String settingsAppearance = 'Apariencia';
  static const String settingsThemeSystem = 'Sistema';
  static const String settingsThemeLight = 'Claro';
  static const String settingsThemeDark = 'Oscuro';

  static const String settingsDiagnostics = 'Diagnóstico';
  static const String settingsSimulateOutage = 'Simular caída del servicio';
  static const String settingsSimulateOutageMessage =
      'Con red activa, toda consulta falla como si la API no respondiera. Sirve '
      'para demostrar el estado «Servicio no disponible» y que los datos locales '
      'siguen disponibles.';
  static const String settingsRecheck = 'Comprobar el servicio';
  static const String settingsClearCache = 'Borrar caché';
  static const String settingsCleared = 'Caché borrada';

  static const String settingsAbout = 'Acerca de';
  static const String settingsVersion = 'Versión';
  static const String settingsLayers =
      'Arquitectura en capas: presentación, dominio, datos y núcleo.';
}
