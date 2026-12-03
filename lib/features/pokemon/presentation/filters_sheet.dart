import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../app/localization/strings.dart';
import '../../../../app/theme/theme.dart';
import '../domain/catalog_filter.dart';
import '../domain/filter_options.dart';

/// Hoja modal con filtros por tipo y generación y ordenación
class FiltersSheet extends ConsumerWidget {
  const FiltersSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (BuildContext context) => const FiltersSheet(),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String language = Localizations.localeOf(context).languageCode;
    final CatalogFilter filter = ref.watch(catalogFilterProvider);

    /// Con el servicio caído o sin red, un filtro sin coincidencias locales no
    /// puede devolver nada: se deshabilita en vez de dejar al usuario en un vacío sin salida
    final bool canReach =
        ref.watch(syncStateProvider).value?.canAttemptRemote ?? true;

    final List<PokeTypeOption> types =
        ref.watch(availableTypesProvider).value ?? const <PokeTypeOption>[];
    final List<GenerationOption> generations =
        ref.watch(availableGenerationsProvider).value ??
        const <GenerationOption>[];
    final List<AbilityOption> abilities =
        ref.watch(availableAbilitiesProvider).value ?? const <AbilityOption>[];

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.92,
      expand: false,
      builder: (BuildContext context, ScrollController controller) {
        return ListView(
          controller: controller,
          padding: EdgeInsets.fromLTRB(
            20,
            0,
            20,
            24 + MediaQuery.viewInsetsOf(context).bottom,
          ),
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    AppStrings.filtersAndSort,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      ref.read(catalogFilterProvider.notifier).clear(),
                  child: Text(AppStrings.clearFilters),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              AppStrings.sortBy,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: PokemonSort.values
                  .map(
                    (PokemonSort sort) => ChoiceChip(
                      label: Text(_sortLabel(sort)),
                      selected: filter.sort == sort,
                      onSelected: (bool _) => ref
                          .read(catalogFilterProvider.notifier)
                          .setSort(sort),
                    ),
                  )
                  .toList(growable: false),
            ),
            const SizedBox(height: 20),
            Text(
              AppStrings.types,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: types
                  .map((PokeTypeOption option) {
                    final String name = option.type.name;
                    final bool enabled = canReach || option.hasLocalMatches;
                    final bool selected = filter.types.contains(name);
                    return FilterChip(
                      selectedColor: TypeColors.of(name)
                          .withValues(alpha: 0.35),
                      avatar: CircleAvatar(
                        radius: 8,
                        backgroundColor: TypeColors.of(name),
                      ),
                      label: Text(TypeColors.label(name, language)),
                      selected: selected,
                      onSelected: enabled
                          ? (bool _) => ref
                                .read(catalogFilterProvider.notifier)
                                .toggleType(name)
                          : null,
                    );
                  })
                  .toList(growable: false),
            ),
            const SizedBox(height: 20),
            Text(
              AppStrings.generations,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: generations
                  .map((GenerationOption option) {
                    final bool enabled = canReach || option.hasLocalMatches;
                    return FilterChip(
                      label: Text(
                        '${AppStrings.generation} ${option.generation}',
                      ),
                      selected: filter.generations.contains(option.generation),
                      onSelected: enabled
                          ? (bool _) => ref
                                .read(catalogFilterProvider.notifier)
                                .toggleGeneration(option.generation)
                          : null,
                    );
                  })
                  .toList(growable: false),
            ),

            /// filtro por habilidad. La lista sale del catálogo local,
            /// así funciona sin conexión y solo ofrece opciones con resultados
            const SizedBox(height: 20),
            Text(
              AppStrings.abilities,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            _AbilityPicker(
              options: abilities,
              canReach: canReach,
              language: language,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(AppStrings.applyFilters),
            ),
          ],
        );
      },
    );
  }

  String _sortLabel(PokemonSort sort) {
    switch (sort) {
      case PokemonSort.dexAsc:
        return AppStrings.sortDexAsc;
      case PokemonSort.dexDesc:
        return AppStrings.sortDexDesc;
      case PokemonSort.nameAsc:
        return AppStrings.sortNameAsc;
      case PokemonSort.nameDesc:
        return AppStrings.sortNameDesc;
      case PokemonSort.totalStatsDesc:
        return AppStrings.sortTotalStats;
    }
  }
}

/// Selector de habilidades.
class _AbilityPicker extends ConsumerStatefulWidget {
  const _AbilityPicker({
    required this.options,
    required this.canReach,
    required this.language,
  });

  final List<AbilityOption> options;
  final bool canReach;
  final String language;

  @override
  ConsumerState<_AbilityPicker> createState() => _AbilityPickerState();
}

class _AbilityPickerState extends ConsumerState<_AbilityPicker> {
  static const int _maxChips = 24;

  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final CatalogFilter filter = ref.watch(catalogFilterProvider);

    if (widget.options.isEmpty) {
      return Text(
        AppStrings.abilitiesUnavailable,
        style: Theme.of(context).textTheme.bodySmall,
      );
    }

    final List<AbilityOption> matches = widget.options
        .where((AbilityOption option) => option.matches(_query))
        .toList(growable: false);

    final List<AbilityOption> visible = <AbilityOption>[];
    final Set<String> shown = <String>{};

    for (final String name in filter.abilities) {
      final AbilityOption option = widget.options.firstWhere(
        (AbilityOption candidate) => candidate.name == name,
        orElse: () => AbilityOption(name: name),
      );
      visible.add(option);
      shown.add(name);
    }
    for (final AbilityOption option in matches) {
      if (visible.length >= _maxChips) break;
      if (shown.add(option.name)) visible.add(option);
    }

    final int remaining = matches.length - shown.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            isDense: true,
            hintText: AppStrings.abilitySearchHint,
            prefixIcon: const Icon(Icons.search, size: 20),
            border: const OutlineInputBorder(),
          ),
          onChanged: (String value) => setState(() => _query = value),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: visible
              .map((AbilityOption option) {
                final bool enabled = widget.canReach || option.hasLocalMatches;
                return FilterChip(
                  label: Text(option.label(widget.language)),
                  selected: filter.abilities.contains(option.name),
                  onSelected: enabled
                      ? (bool _) => ref
                            .read(catalogFilterProvider.notifier)
                            .toggleAbility(option.name)
                      : null,
                );
              })
              .toList(growable: false),
        ),
        if (remaining > 0)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              AppStrings.abilitiesShowing(shown.length, matches.length),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
      ],
    );
  }
}
