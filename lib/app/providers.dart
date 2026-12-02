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
import '../features/settings/data/preferences_store.dart';
import '../features/settings/domain/view_mode.dart';

/// Dependencias de la app construidas en el arranque
class AppDependencies {
  AppDependencies({
    required this.database,
    required this.client,
    required this.monitor,
    required this.syncService,
    required this.pokemonRepository,
    required this.preferences,
  });

  final AppDatabase database;
  final GraphQlClient client;
  final ConnectivityMonitor monitor;
  final SyncService syncService;
  final PokemonRepository pokemonRepository;
  final PreferencesStore preferences;

  static Future<AppDependencies> create() async {
    final AppDatabase database = await AppDatabase.open();
    final PreferencesStore preferences = await PreferencesStore.load();

    final GraphQlClient client = GraphQlClient(
      endpoint: Uri.parse('https://graphql.pokeapi.co/v1beta2'),
    );

    final PokemonRepository pokemonRepository = PokemonRepositoryImpl(
      local: PokemonLocalDataSource(database),
      remote: PokemonRemoteDataSource(client),
      database: database,
      client: client,
    );

    final ConnectivityMonitor monitor = ConnectivityMonitor();
    final SyncService syncService = SyncService(monitor: monitor);

    return AppDependencies(
      database: database,
      client: client,
      monitor: monitor,
      syncService: syncService,
      pokemonRepository: pokemonRepository,
      preferences: preferences,
    );
  }

  Future<void> dispose() async {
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

/// Idioma de la interfaz (persistido; por ahora solo hay `es`).
final StateProvider<Locale> localeProvider = StateProvider<Locale>(
  (Ref ref) => Locale(ref.watch(preferencesProvider).languageCode),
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
final StateProvider<bool> simulateOutageProvider = StateProvider<bool>(
  (Ref ref) => ref.watch(preferencesProvider).simulateOutage,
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
