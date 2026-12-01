import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:icc451_pokedex/app/providers.dart';

import 'localization/strings.dart';
import 'theme/theme.dart';
import '../core/widgets/connectivity_indicator.dart';
import '../features/pokemon/presentation/catalog_page.dart';

/// App principal
class PokedexApp extends ConsumerWidget {
  const PokedexApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeMode currTheme = ref.watch(themeModeProvider);
    final Locale locale = ref.watch(localeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appTitle,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: currTheme,
      locale: locale,
      supportedLocales: <Locale>[locale],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,

      /// El indicador de conectividad se inserta en "builder" para que este siempre presente
      builder: (BuildContext context, Widget? child) {
        return Column(
          children: <Widget>[
            const SafeArea(bottom: false, child: ConnectivityIndicator()),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: child ?? const SizedBox.shrink(),
              ),
            ),
          ],
        );
      },
      home: const CatalogPage(),
    );
  }
}
