import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Textos de la aplicación en español e inglés.
final class AppStrings {
  /// `AppStrings` se usa solo a través de sus miembros estáticos, el constructor
  ///  privado existe para que el delegado pueda devolver una instancia marcador
  const AppStrings._();

  /// Idioma activo. Lo actualiza el delegado al cargarse
  static Locale _locale = const Locale('es');

  static const List<Locale> supportedLocales = <Locale>[
    Locale('es'),
    Locale('en'),
  ];

  static const LocalizationsDelegate<AppStrings> delegate =
      _AppStringsDelegate();

  static bool get isEnglish => _locale.languageCode == 'en';

  static String get languageCode => isEnglish ? 'en' : 'es';

  /// Fija el idioma activo a partir del `Locale` resuelto por el framework
  static void apply(Locale locale) {
    _locale = locale.languageCode == 'en'
        ? const Locale('en')
        : const Locale('es');
  }

  /// Cadena del catálogo: `(español, inglés)`
  static String _t(String key) {
    final (String es, String en) = _values[key]!;
    return isEnglish ? en : es;
  }

  // ------------------------------- Generales -------------------------------

  static String get appTitle => _t('appTitle');

  static String get online => _t('online');
  static String get offline => _t('offline');
  static String get serviceUnavailable => _t('serviceUnavailable');
  static String get simulatedOutage => _t('simulatedOutage');
  static String get checking => _t('checking');
  static String get syncing => _t('syncing');
  static String get syncFailed => _t('syncFailed');
  static String get refresh => _t('refresh');

  static String get errorTitle => _t('errorTitle');
  static String get errorService => _t('errorService');
  static String get errorOffline => _t('errorOffline');
  static String get errorLocal => _t('errorLocal');
  static String get errorTimeout => _t('errorTimeout');
  static String get retry => _t('retry');
  static String get cancel => _t('cancel');

  // -------------------------------- Catálogo -------------------------------

  static String get emptyCatalogTitle => _t('emptyCatalogTitle');
  static String get emptyCatalogMessage => _t('emptyCatalogMessage');
  static String get noResultsTitle => _t('noResultsTitle');
  static String get noResultsMessage => _t('noResultsMessage');

  static String get filters => _t('filters');
  static String get clearFilters => _t('clearFilters');
  static String get searchMore => _t('searchMore');
  static String get filtersAndSort => _t('filtersAndSort');
  static String get applyFilters => _t('applyFilters');
  static String get sortBy => _t('sortBy');
  static String get sortDexAsc => _t('sortDexAsc');
  static String get sortDexDesc => _t('sortDexDesc');
  static String get sortNameAsc => _t('sortNameAsc');
  static String get sortNameDesc => _t('sortNameDesc');
  static String get sortTotalStats => _t('sortTotalStats');
  static String get searchHint => _t('searchHint');

  static String get types => _t('types');
  static String get generations => _t('generations');
  static String get generation => _t('generation');

  static String get abilities => _t('abilities');
  static String get abilitySearchHint => _t('abilitySearchHint');
  static String get abilitiesUnavailable => _t('abilitiesUnavailable');

  /// `Mostrando 18 de 240` para no dar la impresión de que la lista es corta
  static String abilitiesShowing(int shown, int total) => isEnglish
      ? 'Showing $shown of $total'
      : 'Mostrando $shown de $total';

  static String get endOfCatalog => _t('endOfCatalog');
  static String get loadMore => _t('loadMore');
  static String get downloadAll => _t('downloadAll');

  // ------------------------------- Apariencia ------------------------------

  static String get darkMode => _t('darkMode');
  static String get lightMode => _t('lightMode');
  static String get gridView => _t('gridView');
  static String get listView => _t('listView');

  // --------------------------------- Caché ---------------------------------

  static String get clearCache => _t('clearCache');
  static String get clearCacheTitle => _t('clearCacheTitle');
  static String get clearCacheMessage => _t('clearCacheMessage');
  static String get clearCacheConfirm => _t('clearCacheConfirm');
  static String get cacheCleared => _t('cacheCleared');

  // ------------------------------- Favoritos -------------------------------

  static String get favoritesTab => _t('favoritesTab');
  static String get catalogTab => _t('catalogTab');
  static String get addFavorite => _t('addFavorite');
  static String get removeFavorite => _t('removeFavorite');
  static String get favoritesEmptyTitle => _t('favoritesEmptyTitle');
  static String get favoritesEmptyMessage => _t('favoritesEmptyMessage');

  static String get imageUnavailable => _t('imageUnavailable');

  // -------------------------------- Compartir ------------------------------

  static String get share => _t('share');
  static String get shareCardLegendary => _t('shareCardLegendary');
  static String get shareCardMythical => _t('shareCardMythical');
  static String get sharePreparing => _t('sharePreparing');
  static String get shareFailed => _t('shareFailed');
  static String get shareUnavailable => _t('shareUnavailable');
  static String get shareDismiss => _t('shareDismiss');

  static String shareSavedTo(String path) =>
      isEnglish ? 'Image saved to $path' : 'Imagen guardada en $path';

  static String shareCardFooter(String date) => isEnglish
      ? 'Shared on $date'
      : 'Compartido el $date';

  static String shareText(String name, String dex) => isEnglish
      ? '$name ($dex) — Pokédex'
      : '$name ($dex) — Pokédex';

  // -------------------------------- Cobertura ------------------------------

  static String catalogCoverage(int local, int? remote) =>
      (remote == null || local > remote)
      ? catalogLocalCoverage(local)
      : isEnglish
      ? '$local of $remote Pokémon downloaded'
      : '$local de $remote Pokémon descargados';

  static String catalogLocalCoverage(int local) => isEnglish
      ? '$local Pokémon stored locally'
      : '$local Pokémon en local';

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

  // --------------------------------- Detalle -------------------------------

  static String get detailStats => _t('detailStats');
  static String get detailAbilities => _t('detailAbilities');
  static String get detailMatchups => _t('detailMatchups');
  static String get detailMetadata => _t('detailMetadata');
  static String get detailEvolution => _t('detailEvolution');
  static String get detailNoEvolution => _t('detailNoEvolution');
  static String get detailMoves => _t('detailMoves');
  static String get detailMovesOrderLevel => _t('detailMovesOrderLevel');
  static String get detailMovesOrderName => _t('detailMovesOrderName');
  static String get detailMovesSortBy => _t('detailMovesSortBy');
  static String get detailForms => _t('detailForms');
  static String get detailFormDefault => _t('detailFormDefault');
  static String get detailDescription => _t('detailDescription');

  static String get detailTotal => _t('detailTotal');
  static String get detailHiddenAbility => _t('detailHiddenAbility');
  static String get detailShiny => _t('detailShiny');
  static String get detailNormalArtwork => _t('detailNormalArtwork');

  static String get detailWeakTo => _t('detailWeakTo');
  static String get detailResists => _t('detailResists');
  static String get detailNoMatchups => _t('detailNoMatchups');

  static String get detailHeight => _t('detailHeight');
  static String get detailWeight => _t('detailWeight');
  static String get detailHabitat => _t('detailHabitat');
  static String get detailEggGroups => _t('detailEggGroups');
  static String get detailGenus => _t('detailGenus');
  static String get detailGames => _t('detailGames');

  static String get detailNotSynced => _t('detailNotSynced');
  static String get detailNotSyncedMessage => _t('detailNotSyncedMessage');
  static String get detailNotLocal => _t('detailNotLocal');

  static String get detailMovesEmpty => _t('detailMovesEmpty');
  static String get detailLevel => _t('detailLevel');
  static String get detailPower => _t('detailPower');
  static String get detailPp => _t('detailPp');
  static String get detailAccuracy => _t('detailAccuracy');
  static String get detailValueNone => _t('detailValueNone');

  static String get moveMethodLevelUp => _t('moveMethodLevelUp');
  static String get moveMethodMachine => _t('moveMethodMachine');
  static String get moveMethodTutor => _t('moveMethodTutor');
  static String get moveMethodEgg => _t('moveMethodEgg');
  static String get moveMethodOther => _t('moveMethodOther');

  static String moveMethodLabel(String method) => switch (method) {
    'level-up' => moveMethodLevelUp,
    'machine' => moveMethodMachine,
    'tutor' => moveMethodTutor,
    'egg' => moveMethodEgg,
    _ => moveMethodOther,
  };

  /// Nombre legible de las seis estadísticas base
  static String statLabel(String key) => switch (key) {
    'hp' => _t('statHp'),
    'attack' => _t('statAttack'),
    'defense' => _t('statDefense'),
    'special-attack' => _t('statSpAttack'),
    'special-defense' => _t('statSpDefense'),
    'speed' => _t('statSpeed'),
    _ => key,
  };

  // -------------------------- Requisitos de evolución -----------------------

  static String evoLevel(int level) => '$detailLevel $level';

  static String evoHeldItem(String item) =>
      isEnglish ? 'Holding $item' : 'Con $item';

  static String evoHappiness(int value) =>
      isEnglish ? 'Friendship $value' : 'Felicidad $value';

  static String evoTimeOfDay(String value) => value == 'day'
      ? (isEnglish ? 'During the day' : 'De día')
      : (isEnglish ? 'At night' : 'De noche');

  static String get evoRain => isEnglish ? 'While raining' : 'Con lluvia';

  static String get evoUpsideDown =>
      isEnglish ? 'Upside-down console' : 'Consola invertida';

  static String evoKnownMove(String move) =>
      isEnglish ? 'Knowing $move' : 'Con $move';

  static String get evoCurrentForm =>
      isEnglish ? 'Form shown' : 'Forma mostrada';

  // --------------------------------- Trivia --------------------------------

  static String get triviaTab => _t('triviaTab');
  static String get triviaStart => _t('triviaStart');
  static String get triviaPlayAgain => _t('triviaPlayAgain');
  static String get triviaPreparing => _t('triviaPreparing');
  static String get triviaWhatIsIt => _t('triviaWhatIsIt');
  static String get triviaNotEnoughTitle => _t('triviaNotEnoughTitle');
  static String get triviaScore => _t('triviaScore');
  static String get triviaStreak => _t('triviaStreak');
  static String get triviaAccuracy => _t('triviaAccuracy');
  static String get triviaCorrect => _t('triviaCorrect');
  static String get triviaWrong => _t('triviaWrong');
  static String get triviaTimeUp => _t('triviaTimeUp');
  static String get triviaNext => _t('triviaNext');
  static String get triviaFinish => _t('triviaFinish');
  static String get triviaResultTitle => _t('triviaResultTitle');
  static String get triviaBestStreak => _t('triviaBestStreak');
  static String get triviaRanking => _t('triviaRanking');
  static String get triviaRankingEmpty => _t('triviaRankingEmpty');
  static String get triviaAchievements => _t('triviaAchievements');
  static String get triviaAchievementsEmpty => _t('triviaAchievementsEmpty');
  static String get triviaUnlockedTitle => _t('triviaUnlockedTitle');
  static String get triviaNewGame => _t('triviaNewGame');
  static String get triviaBackToStart => _t('triviaBackToStart');
  static String get triviaError => _t('triviaError');

  static String triviaNotEnoughMessage(int minimum) => isEnglish
      ? 'Trivia only uses the Pokémon stored on this device. You need at '
            'least $minimum and there are fewer right now: download the '
            'catalog with a connection and try again.'
      : 'La trivia usa solo los Pokémon guardados en el dispositivo. '
            'Necesitas al menos $minimum y ahora hay menos: descarga el '
            'catálogo con conexión y vuelve a intentarlo.';

  static String triviaQuestionOf(int current, int total) =>
      isEnglish ? 'Question $current of $total' : 'Pregunta $current de $total';

  static String triviaSeconds(int value) => '$value s';

  static String triviaCorrectAnswer(String label) =>
      isEnglish ? 'It was $label' : 'Era $label';

  /// Reglas de la partida que se muestran en la antesala
  static String triviaRules(int questions, int seconds, int basePoints) =>
      isEnglish
      ? '$questions questions · $seconds s each · $basePoints points per '
            'correct answer plus 1 per remaining second.'
      : '$questions preguntas · $seconds s cada una · $basePoints puntos por '
            'acierto más 1 por segundo restante.';

  // -------------------------------- Ajustes --------------------------------

  static String get settingsTab => _t('settingsTab');
  static String get settingsData => _t('settingsData');
  static String get settingsDataMessage => _t('settingsDataMessage');
  static String get settingsRecords => _t('settingsRecords');
  static String get settingsImages => _t('settingsImages');

  static String settingsImagesValue(int files, String used, String limit) =>
      isEnglish
      ? '$files files · $used of $limit'
      : '$files archivos · $used de $limit';

  static String get settingsLastSync => _t('settingsLastSync');
  static String get settingsNeverSynced => _t('settingsNeverSynced');
  static String get settingsSyncNow => _t('settingsSyncNow');
  static String get settingsSyncNowDone => _t('settingsSyncNowDone');
  static String get settingsDownloadAll => _t('settingsDownloadAll');
  static String get settingsDownloading => _t('settingsDownloading');
  static String get settingsIntegrity => _t('settingsIntegrity');
  static String get settingsIntegrityMessage => _t('settingsIntegrityMessage');
  static String get settingsCheckIntegrity => _t('settingsCheckIntegrity');
  static String get settingsIntegrityClean => _t('settingsIntegrityClean');
  static String get settingsAppearance => _t('settingsAppearance');
  static String get settingsThemeSystem => _t('settingsThemeSystem');
  static String get settingsThemeLight => _t('settingsThemeLight');
  static String get settingsThemeDark => _t('settingsThemeDark');
  static String get settingsLanguage => _t('settingsLanguage');
  static String get settingsLanguageSpanish => 'Español';
  static String get settingsLanguageEnglish => 'English';
  static String get settingsDiagnostics => _t('settingsDiagnostics');
  static String get settingsSimulateOutage => _t('settingsSimulateOutage');
  static String get settingsSimulateOutageMessage =>
      _t('settingsSimulateOutageMessage');
  static String get settingsRecheck => _t('settingsRecheck');
  static String get settingsClearCache => _t('settingsClearCache');
  static String get settingsCleared => _t('settingsCleared');
  static String get settingsAbout => _t('settingsAbout');
  static String get settingsVersion => _t('settingsVersion');
  static String get settingsLayers => _t('settingsLayers');

  static String settingsIntegrityRestored(int count) {
    if (isEnglish) {
      return count == 1 ? '1 record restored' : '$count records restored';
    }
    return count == 1 ? '1 registro restaurado' : '$count registros restaurados';
  }

  // --------------------------- Catálogo de cadenas -------------------------

  static const Map<String, (String, String)> _values =
      <String, (String, String)>{
        'appTitle': ('Pokédex', 'Pokédex'),

        'online': ('En línea', 'Online'),
        'offline': ('Sin conexión', 'Offline'),
        'serviceUnavailable': ('Servicio no disponible', 'Service unavailable'),
        'simulatedOutage': (
          'Servicio no disponible (simulado)',
          'Service unavailable (simulated)',
        ),
        'checking': ('Comprobando conexión…', 'Checking connection…'),
        'syncing': ('Sincronizando…', 'Syncing…'),
        'syncFailed': ('Última sincronización incompleta', 'Last sync incomplete'),
        'simulateOutage': (
          'Simular caída del servicio',
          'Simulate service outage',
        ),
        'refresh': ('Actualizar', 'Refresh'),

        'errorTitle': ('No se pudo actualizar', 'Could not refresh'),
        'errorService': (
          'El servicio no respondió. Se muestran los datos guardados',
          'The service did not respond. Showing saved data',
        ),
        'errorOffline': (
          'No hay conexión. Se muestran los datos guardados',
          'No connection. Showing saved data',
        ),
        'errorLocal': (
          'No se pudo leer la base de datos local',
          'Could not read the local database',
        ),
        'errorTimeout': (
          'El servicio tardó demasiado en responder. Se muestran los datos guardados',
          'The service took too long to respond. Showing saved data',
        ),
        'retry': ('Reintentar', 'Retry'),
        'cancel': ('Cancelar', 'Cancel'),

        'emptyCatalogTitle': ('Aún no hay Pokémon', 'No Pokémon yet'),
        'emptyCatalogMessage': (
          'Conéctate a Internet para descargar el catálogo',
          'Connect to the internet to download the catalog',
        ),
        'noResultsTitle': ('Sin resultados', 'No results'),
        'noResultsMessage': (
          'Ningún Pokémon de los descargados cumple los filtros actuales',
          'No downloaded Pokémon matches the current filters',
        ),

        'filters': ('Filtros', 'Filters'),
        'clearFilters': ('Limpiar filtros', 'Clear filters'),
        'searchMore': ('Buscar más', 'Search more'),
        'filtersAndSort': ('Filtros y orden', 'Filters and sorting'),
        'applyFilters': ('Aplicar', 'Apply'),
        'sortBy': ('Ordenar por', 'Sort by'),
        'sortDexAsc': (
          'Número de Pokedex ascendente',
          'Pokédex number ascending',
        ),
        'sortDexDesc': (
          'Número de Pokedex descendente',
          'Pokédex number descending',
        ),
        'sortNameAsc': ('Nombre A-Z', 'Name A-Z'),
        'sortNameDesc': ('Nombre Z-A', 'Name Z-A'),
        'sortTotalStats': ('Estadísticas totales', 'Total stats'),
        'searchHint': ('Buscar Pokémon', 'Search Pokémon'),

        'types': ('Tipos', 'Types'),
        'generations': ('Generaciones', 'Generations'),
        'generation': ('Generación', 'Generation'),

        'abilities': ('Habilidades', 'Abilities'),
        'abilitySearchHint': ('Buscar habilidad', 'Search ability'),
        'abilitiesUnavailable': ('Habilidades no disponibles', 'Abilities unavailable'),

        'endOfCatalog': ('No hay más Pokémon', 'No more Pokémon'),
        'loadMore': ('Cargar más', 'Load more'),
        'downloadAll': ('Descargar catálogo completo', 'Download full catalog'),

        'darkMode': ('Modo Oscuro', 'Dark mode'),
        'lightMode': ('Modo Claro', 'Light mode'),
        'gridView': ('Vista de Grid', 'Grid view'),
        'listView': ('Vista de Lista', 'List view'),

        'clearCache': ('Borrar caché', 'Clear cache'),
        'clearCacheTitle': ('Borrar caché', 'Clear cache'),
        'clearCacheMessage': (
          'Se eliminará la lista de Pokémon guardada localmente y se volverá a descargar desde la red.',
          'The locally saved Pokémon list will be deleted and downloaded again from the network.',
        ),
        'clearCacheConfirm': ('Borrar', 'Delete'),
        'cacheCleared': ('Caché eliminada', 'Cache cleared'),

        'favoritesTab': ('Favoritos', 'Favorites'),
        'catalogTab': ('Pokédex', 'Pokédex'),
        'addFavorite': ('Agregar a favoritos', 'Add to favorites'),
        'removeFavorite': ('Quitar de favoritos', 'Remove from favorites'),
        'favoritesEmptyTitle': ('Todavía no hay favoritos', 'No favorites yet'),
        'favoritesEmptyMessage': (
          'Toca el corazón de un Pokémon en el catálogo para guardarlo aquí. Funciona sin conexión.',
          'Tap the heart on a Pokémon in the catalog to save it here. Works offline.',
        ),

        'imageUnavailable': ('Imagen no disponible', 'Image unavailable'),

        'share': ('Compartir', 'Share'),
        'shareCardLegendary': ('Legendario', 'Legendary'),
        'shareCardMythical': ('Mítico', 'Mythical'),
        'sharePreparing': ('Preparando la imagen…', 'Preparing the image…'),
        'shareFailed': (
          'No se pudo generar la imagen',
          'Could not generate the image',
        ),
        'shareUnavailable': (
          'Compartir no está disponible en este dispositivo',
          'Sharing is not available on this device',
        ),
        'shareDismiss': ('Entendido', 'Got it'),

        'detailStats': ('Estadísticas', 'Stats'),
        'detailAbilities': ('Habilidades', 'Abilities'),
        'detailMatchups': ('Eficacia de tipos', 'Type effectiveness'),
        'detailMetadata': ('Datos', 'Data'),
        'detailEvolution': ('Línea evolutiva', 'Evolution line'),
        'detailNoEvolution': ('Sin evolución', 'No evolution'),
        'detailMoves': ('Movimientos', 'Moves'),
        'detailMovesOrderLevel': ('Por nivel', 'By level'),
        'detailMovesOrderName': ('Por nombre', 'By name'),
        'detailMovesSortBy': ('Ordenar por', 'Sort by'),
        'detailForms': ('Formas', 'Forms'),
        'detailFormDefault': ('Forma base', 'Default form'),
        'detailDescription': ('Descripción', 'Description'),

        'detailTotal': ('Total', 'Total'),
        'detailHiddenAbility': ('Oculta', 'Hidden'),
        'detailShiny': ('Ver variante shiny', 'Show shiny variant'),
        'detailNormalArtwork': ('Ver arte normal', 'Show normal artwork'),

        'detailWeakTo': ('Débil contra', 'Weak to'),
        'detailResists': ('Resiste', 'Resists'),
        'detailNoMatchups': (
          'La tabla de eficacia se descarga junto con el detalle',
          'The effectiveness table is downloaded with the detail',
        ),

        'detailHeight': ('Altura', 'Height'),
        'detailWeight': ('Peso', 'Weight'),
        'detailHabitat': ('Hábitat', 'Habitat'),
        'detailEggGroups': ('Grupos de huevo', 'Egg groups'),
        'detailGenus': ('Categoría', 'Genus'),
        'detailGames': ('Movimientos de', 'Moves from'),

        'detailNotSynced': ('Detalle sin descargar', 'Detail not downloaded'),
        'detailNotSyncedMessage': (
          'Con conexión se descargan las habilidades, la eficacia, los movimientos y la línea evolutiva. Los datos básicos ya están guardados y se ven sin red.',
          'With a connection, abilities, type effectiveness, moves and the evolution line are downloaded. Basic data is already saved and visible offline.',
        ),
        'detailNotLocal': (
          'Este Pokémon no está descargado localmente',
          'This Pokémon is not downloaded locally',
        ),

        'detailMovesEmpty': (
          'Sin movimientos para este método',
          'No moves for this method',
        ),
        'detailLevel': ('Nv.', 'Lv.'),
        'detailPower': ('Potencia', 'Power'),
        'detailPp': ('PP', 'PP'),
        'detailAccuracy': ('Precisión', 'Accuracy'),
        'detailValueNone': ('—', '—'),

        'moveMethodLevelUp': ('Por nivel', 'By level'),
        'moveMethodMachine': ('MT/MO', 'TM/HM'),
        'moveMethodTutor': ('Tutor', 'Tutor'),
        'moveMethodEgg': ('Huevo', 'Egg'),
        'moveMethodOther': ('Otros', 'Other'),

        'statHp': ('PS', 'HP'),
        'statAttack': ('Ataque', 'Attack'),
        'statDefense': ('Defensa', 'Defense'),
        'statSpAttack': ('Ataque Esp.', 'Sp. Atk'),
        'statSpDefense': ('Defensa Esp.', 'Sp. Def'),
        'statSpeed': ('Velocidad', 'Speed'),

        'triviaTab': ('Trivia', 'Trivia'),
        'triviaStart': ('Jugar', 'Play'),
        'triviaPlayAgain': ('Jugar otra vez', 'Play again'),
        'triviaPreparing': ('Preparando la partida…', 'Preparing the game…'),
        'triviaWhatIsIt': ('¿Quién es este Pokémon?', 'Who is this Pokémon?'),
        'triviaNotEnoughTitle': ('Aún no puedes jugar', 'You cannot play yet'),
        'triviaScore': ('Puntos', 'Score'),
        'triviaStreak': ('Racha', 'Streak'),
        'triviaAccuracy': ('Aciertos', 'Correct'),
        'triviaCorrect': ('¡Correcto!', 'Correct!'),
        'triviaWrong': ('No era ese', 'Not that one'),
        'triviaTimeUp': ('Se acabó el tiempo', "Time's up"),
        'triviaNext': ('Siguiente', 'Next'),
        'triviaFinish': ('Ver resultado', 'See result'),
        'triviaResultTitle': ('Partida terminada', 'Game over'),
        'triviaBestStreak': ('Mejor racha', 'Best streak'),
        'triviaRanking': ('Mejores partidas', 'Best games'),
        'triviaRankingEmpty': (
          'Todavía no hay partidas guardadas',
          'No saved games yet',
        ),
        'triviaAchievements': ('Logros', 'Achievements'),
        'triviaAchievementsEmpty': (
          'Aún no has desbloqueado ningún logro',
          'No achievements unlocked yet',
        ),
        'triviaUnlockedTitle': ('Logro desbloqueado', 'Achievement unlocked'),
        'triviaNewGame': ('Nueva partida', 'New game'),
        'triviaBackToStart': ('Volver al inicio', 'Back to start'),
        'triviaError': ('No se pudo cargar la partida', 'Could not load the game'),

        'settingsTab': ('Ajustes', 'Settings'),
        'settingsData': ('Datos en el dispositivo', 'Data on this device'),
        'settingsDataMessage': (
          'La aplicación siempre lee de esta base local: el servicio solo la mantiene actualizada.',
          'The app always reads from this local database: the service only keeps it up to date.',
        ),
        'settingsRecords': ('Registros guardados', 'Saved records'),
        'settingsImages': ('Imágenes en caché', 'Image cache'),
        'settingsLastSync': ('Última sincronización', 'Last sync'),
        'settingsNeverSynced': ('sin sincronizar', 'never synced'),
        'settingsSyncNow': ('Sincronizar ahora', 'Sync now'),
        'settingsSyncNowDone': ('Catálogo sincronizado', 'Catalog synced'),
        'settingsDownloadAll': (
          'Descargar catálogo completo',
          'Download full catalog',
        ),
        'settingsDownloading': ('Descargando catálogo…', 'Downloading catalog…'),
        'settingsIntegrity': ('Integridad de los datos', 'Data integrity'),
        'settingsIntegrityMessage': (
          'Compara cada fila con el hash guardado y restaura desde el servicio las que se hayan alterado por fuera de la aplicación. Los favoritos, el ranking y los logros no se tocan.',
          'Compares every row with the stored hash and restores from the service the ones changed outside the app. Favorites, ranking and achievements are never touched.',
        ),
        'settingsCheckIntegrity': ('Comprobar ahora', 'Check now'),
        'settingsIntegrityClean': (
          'Todo coincide con lo guardado',
          'Everything matches what is stored',
        ),
        'settingsAppearance': ('Apariencia', 'Appearance'),
        'settingsThemeSystem': ('Sistema', 'System'),
        'settingsThemeLight': ('Claro', 'Light'),
        'settingsThemeDark': ('Oscuro', 'Dark'),
        'settingsLanguage': ('Idioma', 'Language'),
        'settingsDiagnostics': ('Diagnóstico', 'Diagnostics'),
        'settingsSimulateOutage': (
          'Simular caída del servicio',
          'Simulate service outage',
        ),
        'settingsSimulateOutageMessage': (
          'Con red activa, toda consulta falla como si la API no respondiera. Sirve para demostrar el estado «Servicio no disponible» y que los datos locales siguen disponibles.',
          'With network available, every request fails as if the API were down. Use it to show the "Service unavailable" state and that local data stays available.',
        ),
        'settingsRecheck': ('Comprobar el servicio', 'Check the service'),
        'settingsClearCache': ('Borrar caché', 'Clear cache'),
        'settingsCleared': ('Caché borrada', 'Cache cleared'),
        'settingsAbout': ('Acerca de', 'About'),
        'settingsVersion': ('Versión', 'Version'),
        'settingsLayers': (
          'Arquitectura en capas: presentación, dominio, datos y núcleo.',
          'Layered architecture: presentation, domain, data and core.',
        ),
      };
}

/// Delegado de localización: resuelve el `Locale` activo y se lo comunica a
/// [AppStrings] para que las cadenas estáticas respondan en ese idioma.
class _AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const _AppStringsDelegate();

  @override
  bool isSupported(Locale locale) => AppStrings.supportedLocales.any(
    (Locale supported) => supported.languageCode == locale.languageCode,
  );

  @override
  Future<AppStrings> load(Locale locale) {
    AppStrings.apply(locale);

    /// `AppStrings` no tiene instancias útiles (todas las cadenas son
    /// estáticas), así que el delegado devuelve una sola instancia marcador
    return SynchronousFuture<AppStrings>(const AppStrings._());
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppStrings> old) => false;
}
