import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../app/localization/strings.dart';
import '../sync/sync_state.dart';

/// Indicador global de conectividad, disponible y fija en todas las pantallas
class ConnectivityIndicator extends ConsumerWidget {
  const ConnectivityIndicator({this.coverage, super.key});

  final String? coverage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final SyncState state =
        ref.watch(syncStateProvider).value ?? const SyncState();

    final ({String label, _IndicatorStyle style}) appearance = switch (state) {
      SyncState(isSyncing: true) => (
        label: AppStrings.syncing,
        style: _IndicatorStyle.syncing,
      ),
      SyncState(service: ServiceStatus.online) => (
        label: AppStrings.online,
        style: _IndicatorStyle.online,
      ),
      SyncState(service: ServiceStatus.offline) => (
        label: AppStrings.offline,
        style: _IndicatorStyle.offline,
      ),
      SyncState(service: ServiceStatus.unavailable) => (
        label: state.simulateOutage
            ? AppStrings.simulatedOutage
            : AppStrings.serviceUnavailable,
        style: _IndicatorStyle.unavailable,
      ),
      _ => (label: AppStrings.checking, style: _IndicatorStyle.verifying),
    };

    final List<String> details = <String>[
      if (state.hasSyncError && !state.isSyncing) AppStrings.syncFailed,
      ?coverage,
    ];
    final String? detail = details.isEmpty ? null : details.join(' - ');

    final String semanticsLabel = detail == null
        ? '${AppStrings.appTitle}, ${appearance.label}'
        : '${AppStrings.appTitle}, ${appearance.label}, $detail';

    return Semantics(
      liveRegion: true,
      label: semanticsLabel,
      child: ExcludeSemantics(
        child: Material(
          color: appearance.style.background,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
            child: Row(
              children: <Widget>[
                Icon(
                  appearance.style.icon,
                  size: 18,
                  color: appearance.style.foreground,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: <InlineSpan>[
                        TextSpan(
                          text: appearance.label,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        if (detail != null)
                          TextSpan(
                            text: ' - $detail',
                            style: TextStyle(
                              color: appearance.style.foreground.withValues(
                                alpha: 0.75,
                              ),
                            ),
                          ),
                      ],
                    ),
                    style: Theme.of(context).textTheme.labelLarge
                        ?.copyWith(color: appearance.style.foreground),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _IndicatorStyle {
  const _IndicatorStyle({
    required this.icon,
    required this.background,
    required this.foreground,
  });

  static const _IndicatorStyle online = _IndicatorStyle(
    icon: Icons.cloud_done_outlined,
    background: Color(0xFFDDF3E4),
    foreground: Color(0xFF10562B),
  );

  static const _IndicatorStyle offline = _IndicatorStyle(
    icon: Icons.wifi_off_outlined,
    background: Color(0xFFE6E4EB),
    foreground: Color(0xFF3B3540),
  );

  static const _IndicatorStyle verifying = _IndicatorStyle(
    icon: Icons.hourglass_empty,
    background: Color(0xFFE7E7EA),
    foreground: Color(0xFF3A3A40),
  );

  static const _IndicatorStyle unavailable = _IndicatorStyle(
    icon: Icons.cloud_off_outlined,
    background: Color(0xFFFFE6E6),
    foreground: Color(0xFF9B0000),
  );

  static const _IndicatorStyle syncing = _IndicatorStyle(
    icon: Icons.sync_outlined,
    background: Color(0xFFE1F5FE),
    foreground: Color(0xFF01579B),
  );

  final IconData icon;
  final Color background;
  final Color foreground;
}
