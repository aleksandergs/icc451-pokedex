import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/localization/strings.dart';
import '../features/favorites/presentation/favorites_page.dart';
import '../features/pokemon/presentation/catalog_page.dart';
import '../features/settings/presentation/settings_page.dart';
import '../features/trivia/presentation/trivia_page.dart';

/// Contenedor de las pantallas principales
class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// `IndexedStack` conserva el scroll y la ventana del catálogo al cambiar de pestaña,
      /// pero mantiene las dos pantallas en el mismo árbol: sin `HeroMode` habría dos héroes
      /// con la misma etiqueta y Flutter lanzaría "multiple heroes that share the same tag"
      body: IndexedStack(
        index: _index,
        children: <Widget>[
          HeroMode(enabled: _index == 0, child: const CatalogPage()),
          HeroMode(enabled: _index == 1, child: const FavoritesPage()),
          HeroMode(enabled: _index == 2, child: const TriviaPage()),
          HeroMode(enabled: _index == 3, child: const SettingsPage()),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (int index) => setState(() => _index = index),
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.catching_pokemon_outlined),
            selectedIcon: Icon(Icons.catching_pokemon),
            label: AppStrings.catalogTab,
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: AppStrings.favoritesTab,
          ),
          NavigationDestination(
            icon: Icon(Icons.question_mark_outlined),
            selectedIcon: Icon(Icons.question_mark),
            label: AppStrings.triviaTab,
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: AppStrings.settingsTab,
          ),
        ],
      ),
    );
  }
}
