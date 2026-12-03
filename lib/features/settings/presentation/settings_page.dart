import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/localization/strings.dart';
import '../../../app/providers.dart';
import '../../../core/cache/image_store.dart';
import '../../../core/errors/failure.dart';
import '../../../core/sync/sync_state.dart';
import '../../pokemon/presentation/catalog_notifier.dart';

/// Ajustes de la aplicación
class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  bool _syncing = false;
  bool _checking = false;
  String? _integrityMessage;

  /// Tamaño de la caché de imágenes en disco. `null` mientras carga
  ({int files, int bytes})? _imageStats;

  @override
  void initState() {
    super.initState();
    _loadImageStats();

    ImageStore.instance.revision.addListener(_onImagesChanged);
  }

  @override
  void dispose() {
    ImageStore.instance.revision.removeListener(_onImagesChanged);
    super.dispose();
  }

  void _onImagesChanged() => unawaited(_loadImageStats());

  Future<void> _loadImageStats() async {
    final ({int files, int bytes}) stats = await ImageStore.instance.stats();
    if (!mounted) return;
    setState(() => _imageStats = stats);
  }

  Future<void> _syncNow() async {
    if (_syncing) return;
    setState(() => _syncing = true);
    try {
      /// Un `refresh` indexa un lote, verifica las filas visibles y relee la
      /// ventana: es la sincronización incremental, no la descarga completa
      await ref.read(catalogProvider.notifier).refresh();
      await ref.read(syncServiceProvider).refreshAvailability();
      if (!mounted) return;
      _snack(AppStrings.settingsSyncNowDone);
    } on Object catch (error) {
      if (!mounted) return;
      _snack(_messageFor(error));
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  Future<void> _downloadAll() async {
    await ref.read(catalogProvider.notifier).downloadCatalog();
    if (!mounted) return;
    final CatalogState state =
        ref.read(catalogProvider).value ?? const CatalogState();
    if (state.error != null) _snack(_messageFor(state.error!));
  }

  Future<void> _checkIntegrity() async {
    if (_checking) return;
    setState(() {
      _checking = true;
      _integrityMessage = null;
    });

    try {
      final List<int> restored = await ref
          .read(syncServiceProvider)
          .track(() => ref.read(pokemonRepositoryProvider).verifyIntegrity());

      /// La restauración reescribe filas: la ventana visible debe releerse
      await ref.read(catalogProvider.notifier).refresh();
      if (!mounted) return;

      setState(() {
        _checking = false;
        _integrityMessage = restored.isEmpty
            ? AppStrings.settingsIntegrityClean
            : AppStrings.settingsIntegrityRestored(restored.length);
      });
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _checking = false;
        _integrityMessage = _messageFor(error);
      });
    }
  }

  Future<void> _setSimulateOutage(bool enabled) async {
    await ref.read(simulateOutageProvider.notifier).setEnabled(enabled);

    /// Se revalida al instante para que el indicador cambie sin esperar al sondeo periódico
    await ref
        .read(syncServiceProvider)
        .refreshAvailability(showVerifying: true);
  }

  Future<void> _confirmClearCache() async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: Text(AppStrings.clearCacheTitle),
        content: Text(AppStrings.clearCacheMessage),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(AppStrings.clearCacheConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    /// El borrado de caché incluye las imágenes en disco, no solo las tablas
    await ImageStore.instance.clear();

    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();

    await ref.read(catalogProvider.notifier).clearCache();
    if (!mounted) return;
    setState(() {
      _integrityMessage = null;
      _imageStats = null;
    });
    await _loadImageStats();
    if (!mounted) return;
    _snack(AppStrings.settingsCleared);
  }

  void _snack(String message) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));

  String _messageFor(Object error) => error is AppFailure
      ? switch (error.type) {
          FailureType.noConnection => AppStrings.errorOffline,
          FailureType.timeout => AppStrings.errorTimeout,
          FailureType.local => AppStrings.errorLocal,
          _ => AppStrings.errorService,
        }
      : AppStrings.errorService;

  @override
  Widget build(BuildContext context) {
    final CatalogState catalog =
        ref.watch(catalogProvider).value ?? const CatalogState();
    final SyncState sync =
        ref.watch(syncStateProvider).value ?? const SyncState();
    final ThemeMode themeMode = ref.watch(themeModeProvider);
    final Locale locale = ref.watch(localeProvider);
    final bool simulateOutage = ref.watch(simulateOutageProvider);
    final bool canReach = sync.canAttemptRemote;

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.settingsTab)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: <Widget>[
          _Section(
            icon: Icons.storage_outlined,
            title: AppStrings.settingsData,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  AppStrings.settingsDataMessage,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                _KeyValue(
                  label: AppStrings.settingsRecords,
                  value: AppStrings.catalogCoverage(
                    catalog.coverage.local,
                    catalog.coverage.remote,
                  ),
                ),
                _KeyValue(
                  label: AppStrings.settingsLastSync,
                  value:
                      _formatTime(catalog.coverage.lastSync) ??
                      AppStrings.settingsNeverSynced,
                ),

                _KeyValue(
                  label: AppStrings.settingsImages,
                  value: _imageStats == null
                      ? '…'
                      : AppStrings.settingsImagesValue(
                          _imageStats!.files,
                          _formatBytes(_imageStats!.bytes),
                          _formatBytes(ImageStore.maxBytes),
                        ),
                ),

                if (catalog.downloading) ...<Widget>[
                  const SizedBox(height: 12),
                  const LinearProgressIndicator(minHeight: 3),
                  const SizedBox(height: 6),
                  Text(
                    AppStrings.settingsDownloading,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    FilledButton.icon(
                      onPressed: _syncing || !canReach ? null : _syncNow,
                      icon: _syncing
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.sync),
                      label: Text(AppStrings.settingsSyncNow),
                    ),
                    OutlinedButton.icon(
                      onPressed: catalog.downloading || catalog.refreshing || !canReach
                          ? null
                          : _downloadAll,
                      icon: const Icon(Icons.cloud_download_outlined),
                      label: Text(AppStrings.settingsDownloadAll),
                    ),
                  ],
                ),
              ],
            ),
          ),

          _Section(
            icon: Icons.shield_outlined,
            title: AppStrings.settingsIntegrity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  AppStrings.settingsIntegrityMessage,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        _integrityMessage ?? '',
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(fontStyle: FontStyle.italic),
                      ),
                    ),
                    if (_checking)
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    else
                      TextButton.icon(
                        onPressed: canReach ? _checkIntegrity : null,
                        icon: const Icon(Icons.fact_check_outlined),
                        label: Text(AppStrings.settingsCheckIntegrity),
                      ),
                  ],
                ),
              ],
            ),
          ),

          _Section(
            icon: Icons.palette_outlined,
            title: AppStrings.settingsAppearance,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                segments: <ButtonSegment<ThemeMode>>[
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.system,
                    icon: const Icon(Icons.brightness_auto),
                    label: Text(AppStrings.settingsThemeSystem),
                  ),
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.light,
                    icon: const Icon(Icons.light_mode),
                    label: Text(AppStrings.settingsThemeLight),
                  ),
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.dark,
                    icon: const Icon(Icons.dark_mode),
                    label: Text(AppStrings.settingsThemeDark),
                  ),
                ],
                selected: <ThemeMode>{themeMode},
                onSelectionChanged: (Set<ThemeMode> selection) => ref
                    .read(themeModeProvider.notifier)
                    .setMode(selection.first),
              ),
            ),
          ),

          _Section(
            icon: Icons.translate,
            title: AppStrings.settingsLanguage,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SegmentedButton<String>(
                showSelectedIcon: false,
                segments: <ButtonSegment<String>>[
                  ButtonSegment<String>(
                    value: 'es',
                    label: Text(AppStrings.settingsLanguageSpanish),
                  ),
                  ButtonSegment<String>(
                    value: 'en',
                    label: Text(AppStrings.settingsLanguageEnglish),
                  ),
                ],
                selected: <String>{locale.languageCode},
                onSelectionChanged: (Set<String> selection) => ref
                    .read(localeProvider.notifier)
                    .setLanguage(selection.first),
              ),
            ),
          ),

          _Section(
            icon: Icons.monitor_heart_outlined,
            title: AppStrings.settingsDiagnostics,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  secondary: const Icon(Icons.warning_amber_rounded),
                  title: Text(AppStrings.settingsSimulateOutage),
                  subtitle: Text(AppStrings.settingsSimulateOutageMessage),
                  value: simulateOutage,
                  onChanged: _setSimulateOutage,
                ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: OutlinedButton.icon(
                    onPressed: () => ref
                        .read(syncServiceProvider)
                        .refreshAvailability(showVerifying: true),
                    icon: const Icon(Icons.network_check),
                    label: Text(AppStrings.settingsRecheck),
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    onPressed: _confirmClearCache,
                    icon: const Icon(Icons.delete_sweep_outlined),
                    label: Text(AppStrings.settingsClearCache),
                  ),
                ),
              ],
            ),
          ),

          _Section(
            icon: Icons.info_outline,
            title: AppStrings.settingsAbout,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _KeyValue(
                  label: AppStrings.settingsVersion,
                  value: '1.0.0+1',
                ),
                Text(
                  AppStrings.settingsLayers,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String? _formatTime(DateTime? time) {
  if (time == null) return null;
  return '${time.hour.toString().padLeft(2, '0')}:'
      '${time.minute.toString().padLeft(2, '0')}';
}

String _formatBytes(int bytes) {
  if (bytes <= 0) return '0 B';
  const suffixes = <String>['B', 'kB', 'MB', 'GB', 'TB'];
  final int i = (math.log(bytes) / math.log(1024)).floor();
  final double value = bytes / math.pow(1024, i);
  return '${value.toStringAsFixed(1)} ${suffixes[i]}';
}

class _Section extends StatelessWidget {
  const _Section({
    required this.icon,
    required this.title,
    required this.child,
  });

  final IconData icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(icon, size: 18, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _KeyValue extends StatelessWidget {
  const _KeyValue({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
