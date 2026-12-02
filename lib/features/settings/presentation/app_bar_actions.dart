import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/localization/strings.dart';
import '../../../app/providers.dart';
import '../domain/view_mode.dart';

/// Acciones globales que se repiten en las pantallas con listados

/// Alterna entre rejilla y lista (persistido)
class ViewModeButton extends ConsumerWidget {
  const ViewModeButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ViewMode mode = ref.watch(catalogViewProvider);
    final bool isGrid = mode == ViewMode.grid;

    return IconButton(
      tooltip: isGrid ? AppStrings.gridView : AppStrings.listView,
      onPressed: () => ref.read(catalogViewProvider.notifier).toggle(),
      icon: Icon(isGrid ? Icons.grid_view : Icons.list),
    );
  }
}

/// Alterna entre tema claro y oscuro (persistido)
class ThemeModeButton extends ConsumerWidget {
  const ThemeModeButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /// El brillo real resuelve también el caso `ThemeMode.system`
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return IconButton(
      tooltip: isDark ? AppStrings.darkMode : AppStrings.lightMode,
      onPressed: () => ref
          .read(themeModeProvider.notifier)
          .setMode(isDark ? ThemeMode.light : ThemeMode.dark),
      icon: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
    );
  }
}
