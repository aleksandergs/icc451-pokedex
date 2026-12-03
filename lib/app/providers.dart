import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_riverpod/misc.dart';

import '../core/database/database.dart';
import '../core/network/graphql_client.dart';
import '../core/sync/connectivity_monitor.dart';
import '../core/sync/sync_service.dart';
import '../core/sync/sync_state.dart';
import '../features/pokemon/data/pokemon_local_datasource.dart';
import '../features/pokemon/data/pokemon_remote_datasource.dart';
import '../features/pokemon/data/pokemon_repository_impl.dart';
import '../features/pokemon/domain/catalog_filter.dart';
import '../features/pokemon/domain/filter_options.dart';
import '../features/pokemon/domain/pokemon.dart';
import '../features/pokemon/domain/pokemon_repository.dart';
import '../features/favorites/data/favorites_repository_impl.dart';
import '../features/favorites/domain/favorites_repository.dart';
import '../features/settings/data/preferences_store.dart';
import '../features/settings/domain/view_mode.dart';
import '../features/trivia/data/trivia_repository_impl.dart';
import '../features/trivia/domain/trivia.dart';
import '../features/trivia/domain/trivia_repository.dart';

/// Dependencias de la app construidas en el arranque
class AppDependencies {
  AppDependencies({
    required this.database,
    required this.client,
    required this.monitor,
    required this.syncService,
    required this.pokemonRepository,
    required this.favoritesRepository,
    required this.triviaRepository,
    required this.preferences,
  });

  final AppDatabase database;
  final GraphQlClient client;
  final ConnectivityMonitor monitor;
  final SyncService syncService;
  final PokemonRepository pokemonRepository;
  final FavoritesRepository favoritesRepository;
  final TriviaRepository triviaRepository;
  final PreferencesStore preferences;

  static Future<AppDependencies> create() async {
    final AppDatabase database = await AppDatabase.open();
    final PreferencesStore preferences = await PreferencesStore.load();

    final GraphQlClient client = GraphQlClient(
      endpoint: Uri.parse('https://graphql.pokeapi.co/v1beta2'),

      /// Mecanismo documentado de PA-08: con red activa, toda consulta falla
      /// como si la API no respondiera. Lo activa el interruptor de depuración.
      simulateOutage: () => preferences.simulateOutage,
    );

    final PokemonLocalDataSource local = PokemonLocalDataSource(database);

    final PokemonRepository pokemonRepository = PokemonRepositoryImpl(
      local: local,
      remote: PokemonRemoteDataSource(client),
      database: database,
      client: client,
    );

    final FavoritesRepository favoritesRepository = FavoritesRepositoryImpl(
      database: database,
      local: local,
    );

    final TriviaRepository triviaRepository = TriviaRepositoryImpl(
      database: database,
    );

    final ConnectivityMonitor monitor = ConnectivityMonitor();
    final SyncService syncService = SyncService(
      monitor: monitor,
      client: client,
      simulating: () => preferences.simulateOutage,

      /// el coordinador programa la comprobación de integridad al
      /// arrancar y cada minuto, sin que la UI tenga que recordarlo.
      integrityCheck: () => pokemonRepository.verifyIntegrity(),
    );

    return AppDependencies(
      database: database,
      client: client,
      monitor: monitor,
      syncService: syncService,
      pokemonRepository: pokemonRepository,
      favoritesRepository: favoritesRepository,
      triviaRepository: triviaRepository,
      preferences: preferences,
    );
  }

  Future<void> dispose() async {
    await syncService.dispose();
    client.dispose();
    await database.close();
  }
}

final Provider<AppDependencies> appDependenciesProvider =
    Provider<AppDependencies>(
      (Ref ref) => throw UnimplementedError('appDependenciesProvider'),
    );

final Provider<PokemonRepository> pokemonRepositoryProvider =
    Provider<PokemonRepository>(
      (Ref ref) => ref.watch(appDependenciesProvider).pokemonRepository,
    );

final Provider<SyncService> syncServiceProvider = Provider<SyncService>(
  (Ref ref) => ref.watch(appDependenciesProvider).syncService,
);

/// Estado global de conexion que alimenta el indicador
final StreamProvider<SyncState> syncStateProvider = StreamProvider<SyncState>(
  (Ref ref) => ref.watch(syncServiceProvider).stream,
);

final Provider<PreferencesStore> preferencesProvider =
    Provider<PreferencesStore>(
      (Ref ref) => ref.watch(appDependenciesProvider).preferences,
    );

/// Modo claro/oscuro. Persiste cada cambio para conservarlo entre sesiones.
class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier(this._preferences) : super(_preferences.themeMode);

  final PreferencesStore _preferences;

  void toggle() =>
      setMode(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);

  void setMode(ThemeMode mode) {
    if (mode == state) return;
    state = mode;
    _preferences.setThemeMode(mode);
  }
}

final StateNotifierProvider<ThemeModeNotifier, ThemeMode> themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>(
      (Ref ref) => ThemeModeNotifier(ref.watch(preferencesProvider)),
    );

/// Idioma de la interfaz (español o inglés). Persiste cada cambio.
class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier(this._preferences) : super(Locale(_preferences.languageCode));

  final PreferencesStore _preferences;

  void setLanguage(String languageCode) {
    if (languageCode == state.languageCode) return;
    state = Locale(languageCode);
    _preferences.setLanguageCode(languageCode);
  }
}

final StateNotifierProvider<LocaleNotifier, Locale> localeProvider =
    StateNotifierProvider<LocaleNotifier, Locale>(
      (Ref ref) => LocaleNotifier(ref.watch(preferencesProvider)),
    );

/// Vista del catálogo (rejilla o lista). Persiste cada cambio.
class CatalogViewNotifier extends StateNotifier<ViewMode> {
  CatalogViewNotifier(this._preferences) : super(_preferences.viewMode);

  final PreferencesStore _preferences;

  void toggle() =>
      setMode(state == ViewMode.grid ? ViewMode.list : ViewMode.grid);

  void setMode(ViewMode mode) {
    if (mode == state) return;
    state = mode;
    _preferences.setViewMode(mode);
  }
}

/// Interruptor de simulación de indisponibilidad de la API
class SimulateOutageNotifier extends StateNotifier<bool> {
  SimulateOutageNotifier(this._preferences)
    : super(_preferences.simulateOutage);

  final PreferencesStore _preferences;

  Future<void> toggle() => setEnabled(!state);

  Future<void> setEnabled(bool enabled) async {
    await _preferences.setSimulateOutage(enabled);
    state = enabled;
  }
}

final StateNotifierProvider<SimulateOutageNotifier, bool>
simulateOutageProvider = StateNotifierProvider<SimulateOutageNotifier, bool>(
  (Ref ref) => SimulateOutageNotifier(ref.watch(preferencesProvider)),
);

final StateNotifierProvider<CatalogViewNotifier, ViewMode> catalogViewProvider =
    StateNotifierProvider<CatalogViewNotifier, ViewMode>(
      (Ref ref) => CatalogViewNotifier(ref.watch(preferencesProvider)),
    );

/// Filtros del catálogo (búsqueda, tipos, generaciones y orden).
class CatalogFilterNotifier extends StateNotifier<CatalogFilter> {
  CatalogFilterNotifier(this._preferences) : super(_preferences.catalogFilter);

  final PreferencesStore _preferences;

  void update(CatalogFilter filter) {
    state = filter;
    _preferences.setCatalogFilter(filter);
  }

  void setSearch(String search) => update(state.copyWith(search: search));
  void toggleType(String type) => update(state.toggleType(type));
  void toggleGeneration(int generation) =>
      update(state.toggleGeneration(generation));
  void toggleAbility(String ability) => update(state.toggleAbility(ability));
  void setSort(PokemonSort sort) => update(state.copyWith(sort: sort));
  void clear() => update(state.clearSelection());
}

final StateNotifierProvider<CatalogFilterNotifier, CatalogFilter>
catalogFilterProvider =
    StateNotifierProvider<CatalogFilterNotifier, CatalogFilter>(
      (Ref ref) => CatalogFilterNotifier(ref.watch(preferencesProvider)),
    );

/// Opciones de filtro: catálogo estático de tipos con cuántos hay en local
final FutureProvider<List<PokeTypeOption>> availableTypesProvider =
    FutureProvider.autoDispose<List<PokeTypeOption>>(
      (Ref ref) => ref.watch(pokemonRepositoryProvider).availableTypes(),
    );

final FutureProvider<List<GenerationOption>> availableGenerationsProvider =
    FutureProvider.autoDispose<List<GenerationOption>>(
      (Ref ref) => ref.watch(pokemonRepositoryProvider).availableGenerations(),
    );

/// Habilidades disponibles en el catálogo local (RF-FIL-02). Se lee del catálogo
/// para que la lista sea la misma con o sin conexión.
final FutureProvider<List<AbilityOption>> availableAbilitiesProvider =
    FutureProvider.autoDispose<List<AbilityOption>>(
      (Ref ref) => ref.watch(pokemonRepositoryProvider).availableAbilities(),
    );

final StreamProviderFamily<PokemonDetail?, int> detailProvider = StreamProvider
    .autoDispose
    .family<PokemonDetail?, int>(
      (Ref ref, int id) => ref.watch(pokemonRepositoryProvider).watchDetail(id),
    );

final StreamProviderFamily<PokemonSummary?, int> summaryProvider =
    StreamProvider.autoDispose.family<PokemonSummary?, int>(
      (Ref ref, int id) =>
          ref.watch(pokemonRepositoryProvider).watchSummary(id),
    );

final Provider<FavoritesRepository> favoritesRepositoryProvider =
    Provider<FavoritesRepository>(
      (Ref ref) => ref.watch(appDependenciesProvider).favoritesRepository,
    );

final StreamProvider<Set<int>> favoriteIdsProvider = StreamProvider<Set<int>>(
  (Ref ref) => ref.watch(favoritesRepositoryProvider).watchFavoriteIds(),
);

/// Favoritos con los datos del Pokémon, para la pantalla dedicada
final StreamProvider<List<PokemonSummary>> favoritesProvider =
    StreamProvider<List<PokemonSummary>>(
      (Ref ref) => ref.watch(favoritesRepositoryProvider).watchFavorites(),
    );

final Provider<TriviaRepository> triviaRepositoryProvider =
    Provider<TriviaRepository>(
      (Ref ref) => ref.watch(appDependenciesProvider).triviaRepository,
    );

/// Cuantos Pokémon hay para jugar. Decide entre la pantalla de inicio y el aviso de catálogo insuficiente
final FutureProvider<int> triviaAvailabilityProvider = FutureProvider<int>(
  (Ref ref) => ref.watch(triviaRepositoryProvider).availableCount(),
);

final StreamProvider<List<TriviaResult>> triviaRankingProvider =
    StreamProvider<List<TriviaResult>>(
      (Ref ref) => ref.watch(triviaRepositoryProvider).watchRanking(),
    );

final StreamProvider<List<TriviaAchievement>> triviaAchievementsProvider =
    StreamProvider<List<TriviaAchievement>>(
      (Ref ref) => ref.watch(triviaRepositoryProvider).watchAchievements(),
    );