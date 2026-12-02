import 'package:flutter/material.dart';

import '../../../app/localization/strings.dart';
import '../../../core/widgets/common_widgets.dart';
import '../domain/pokemon.dart';

/// Tarjeta con un título y el contenido de una sección del detalle
class SectionCard extends StatelessWidget {
  const SectionCard({
    required this.title,
    required this.child,
    required this.icon,
    super.key,
  });

  final String title;
  final Widget child;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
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

/// Barras de estadísticas base con valor y porcentaje sobre el total
class StatBars extends StatelessWidget {
  const StatBars({required this.stats, super.key});

  final PokemonStats stats;

  /// 180 es el máximo real de una estadística base: hace las barras
  /// comparables entre Pokémon
  static const int maxStat = 180;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final int total = stats.total;
    final List<String> keys = PokemonStats.order
        .where((String key) => stats.value(key) > 0)
        .toList(growable: false);

    if (keys.isEmpty) {
      return Text(
        AppStrings.detailValueNone,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }

    return Column(
      children: <Widget>[
        for (final String key in keys)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _StatRow(
              label: AppStrings.statLabel(key),
              value: stats.value(key),
              percentOfTotal: total == 0
                  ? 0
                  : ((stats.value(key) / total) * 100).round(),
            ),
          ),
        const Divider(height: 16),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                AppStrings.detailTotal,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Text(
              '$total',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({
    required this.label,
    required this.value,
    required this.percentOfTotal,
  });

  final String label;
  final int value;
  final int percentOfTotal;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final double ratio = (value / StatBars.maxStat).clamp(0.0, 1.0);

    return Semantics(
      label: '$label $value, $percentOfTotal%',
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 92,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall,
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(minHeight: 8, value: ratio),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 32,
            child: Text(
              '$value',
              textAlign: TextAlign.end,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(
            width: 42,
            child: Text(
              '$percentOfTotal%',
              textAlign: TextAlign.end,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Habilidades con el indicador de «oculta» y el efecto resumido
class AbilityList extends StatelessWidget {
  const AbilityList({required this.abilities, this.language = 'es', super.key});

  final List<PokemonAbility> abilities;
  final String language;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (final PokemonAbility ability in abilities)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        _humanize(
                          ability.localizedName(language).isEmpty
                              ? ability.name
                              : ability.localizedName(language),
                        ),
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (ability.isHidden)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          AppStrings.detailHiddenAbility,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onSecondaryContainer,
                          ),
                        ),
                      ),
                  ],
                ),
                if (ability.shortEffect.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      ability.shortEffect,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Debilidades y resistencias calculadas con la tabla local de eficacia
class MatchupSection extends StatelessWidget {
  const MatchupSection({required this.matchups, super.key});

  final Map<String, double> matchups;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    if (matchups.isEmpty) {
      return Text(
        AppStrings.detailNoMatchups,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }

    final List<MapEntry<String, double>> weak =
        matchups.entries
            .where((MapEntry<String, double> e) => e.value > 1)
            .toList()
          ..sort(_byValueDesc);
    final List<MapEntry<String, double>> resist =
        matchups.entries
            .where((MapEntry<String, double> e) => e.value < 1)
            .toList()
          ..sort(_byValueDesc);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (weak.isNotEmpty)
          _Group(label: AppStrings.detailWeakTo, entries: weak),
        if (weak.isNotEmpty && resist.isNotEmpty) const SizedBox(height: 12),
        if (resist.isNotEmpty)
          _Group(label: AppStrings.detailResists, entries: resist),
      ],
    );
  }

  static int _byValueDesc(
    MapEntry<String, double> a,
    MapEntry<String, double> b,
  ) => b.value.compareTo(a.value);
}

class _Group extends StatelessWidget {
  const _Group({required this.label, required this.entries});

  final String label;
  final List<MapEntry<String, double>> entries;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            for (final MapEntry<String, double> entry in entries)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  TypeChip(type: entry.key, dense: true),
                  const SizedBox(width: 4),
                  Text(
                    _multiplierLabel(entry.value),
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

/// ×4, ×2, ×½, ×¼ y ×0 como en el enunciado
String _multiplierLabel(double value) {
  if (value >= 4) return '×4';
  if (value == 2) return '×2';
  if (value == 0.5) return '×½';
  if (value == 0.25) return '×¼';
  if (value == 0) return '×0';
  return '×${value.toStringAsFixed(2).replaceAll(RegExp(r'0+$'), '')}';
}

/// Altura, peso, hábitat, grupos de huevo, categoría y descripción
class MetadataSection extends StatelessWidget {
  const MetadataSection({
    required this.detail,
    this.language = 'es',
    super.key,
  });

  final PokemonDetail detail;
  final String language;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final String genus = detail.genus(language);
    final String flavor = detail.flavor(language);

    final List<({String label, String value})> rows =
        <({String label, String value})>[
          (
            label: AppStrings.detailHeight,
            value: '${detail.heightMeters.toStringAsFixed(1)} m',
          ),
          (
            label: AppStrings.detailWeight,
            value: '${detail.weightKilograms.toStringAsFixed(1)} kg',
          ),
          if (detail.genus(language).isNotEmpty)
            (label: AppStrings.detailGenus, value: genus),
          if (detail.habitat != null && detail.habitat!.isNotEmpty)
            (
              label: AppStrings.detailHabitat,
              value: _humanize(detail.habitat!),
            ),
          if (detail.eggGroups.isNotEmpty)
            (
              label: AppStrings.detailEggGroups,
              value: detail.eggGroups.map(_humanize).join(', '),
            ),
        ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (final ({String label, String value}) row in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(
                  width: 118,
                  child: Text(
                    row.label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(row.value, style: theme.textTheme.bodyMedium),
                ),
              ],
            ),
          ),
        if (flavor.isNotEmpty) ...<Widget>[
          const Divider(height: 16),
          Text(
            AppStrings.detailDescription,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          Text(flavor, style: theme.textTheme.bodyMedium),
        ],
      ],
    );
  }
}

/// `water1` → «Water1», `rough-terrain` → «Rough terrain»
String _humanize(String value) {
  final String clean = value.replaceAll('-', ' ').trim();
  if (clean.isEmpty) return clean;
  return '${clean[0].toUpperCase()}${clean.substring(1)}';
}
