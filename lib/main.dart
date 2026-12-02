import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dart:async';

import 'app/app.dart';
import 'app/providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final AppDependencies dependencies = await AppDependencies.create();

  /// Se resuelve la conectividad antes del primer frame: si no, el indicador
  /// arranca como «sin conexión» (estado por defecto) y cambia de formato al
  /// responder el monitor, lo que se ve como un parpadeo.
  await dependencies.syncService.start();

  runApp(
    ProviderScope(
      overrides: [appDependenciesProvider.overrideWithValue(dependencies)],
      child: const _Bootstrap(),
    ),
  );
}

class _Bootstrap extends ConsumerStatefulWidget {
  const _Bootstrap();

  @override
  ConsumerState<_Bootstrap> createState() => _BootstrapState();
}

class _BootstrapState extends ConsumerState<_Bootstrap> {
  Timer? _integrityTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((Duration _) {
      /// El servicio ya se inició en `main()` antes del primer frame.
      unawaited(_verifyIntegrity());

      _integrityTimer = Timer.periodic(
        const Duration(minutes: 10),
        (Timer _) => unawaited(_verifyIntegrity()),
      );
    });
  }

  @override
  void dispose() {
    _integrityTimer?.cancel();
    super.dispose();
  }

  /// Detecta alteraciones locales del catálogo y las restaura desde PokeAPI
  Future<void> _verifyIntegrity() async {
    if (!ref.read(syncServiceProvider).state.isOnline) return;
    try {
      await ref.read(pokemonRepositoryProvider).verifyIntegrity();
    } on Object catch (error) {
      debugPrint('[Pokedex] verificación de integridad omitida: $error');
    }
  }

  @override
  Widget build(BuildContext context) => const PokedexApp();
}
