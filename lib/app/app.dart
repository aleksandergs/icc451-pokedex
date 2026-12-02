import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:icc451_pokedex/app/providers.dart';

import 'localization/strings.dart';
import 'theme/theme.dart';
import 'home_shell.dart';
import '../core/sync/sync_state.dart';
import '../core/widgets/connectivity_indicator.dart';
import '../features/pokemon/domain/pokemon_repository.dart';
import '../features/pokemon/presentation/catalog_notifier.dart';

/// App principal
class PokedexApp extends ConsumerWidget {
  const PokedexApp({super.key});

  /// Hora corta (HH:mm) para la vigencia de los datos del indicador.
  static String _shortTime(DateTime time) =>
      '${time.hour.toString().padLeft(2, '0')}:'
      '${time.minute.toString().padLeft(2, '0')}';

  /// Resumen de procedencia y vigencia del catálogo para el indicador global
  static String? _coverageLabel(
    CatalogCoverage coverage, {
    required bool isOnline,
  }) {
    if (coverage.local == 0) return null;
    final DateTime? lastSync = coverage.lastSync;
    return AppStrings.coverageWithFreshness(
      coverage.local,
      coverage.remote,
      lastSync == null ? null : _shortTime(lastSync),
      isOnline: isOnline,
    );
  }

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
      supportedLocales: AppStrings.supportedLocales,
      localizationsDelegates: <LocalizationsDelegate<Object?>>[
        AppStrings.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],

      /// El indicador de conectividad se inserta en "builder" para que este siempre presente
      builder: (BuildContext context, Widget? child) {
        return Column(
          children: <Widget>[
            Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? _) {
                final CatalogCoverage coverage =
                    ref.watch(catalogProvider).value?.coverage ??
                    const CatalogCoverage(local: 0);
                final SyncState? sync = ref.watch(syncStateProvider).value;
                final bool showTotal = sync == null || sync.canAttemptRemote;

                return SafeArea(
                  bottom: false,
                  child: ConnectivityIndicator(
                    coverage: _coverageLabel(coverage, isOnline: showTotal),
                  ),
                );
              },
            ),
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
      // ignore: prefer_const_constructors
      home: HomeShell(),
    );
  }
}
