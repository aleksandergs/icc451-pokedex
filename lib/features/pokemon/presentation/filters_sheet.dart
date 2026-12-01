import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../app/localization/strings.dart';
import '../../../../app/theme/theme.dart';
import '../domain/catalog_filter.dart';
import '../domain/pokemon.dart';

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
    final List<PokeType> types =
        ref.watch(availableTypesProvider).value ?? const <PokeType>[];
    final List<int> generations =
        ref.watch(availableGenerationsProvider).value ?? const <int>[];

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.92,
      expand: false,
      builder: (BuildContext context, ScrollController controller) {
        return ListView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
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
                  child: const Text(AppStrings.clearFilters),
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
                  .map(
                    (PokeType type) => FilterChip(
                      selectedColor: TypeColors.of(type.name)
                          .withValues(alpha: 0.35),
                      avatar: CircleAvatar(
                        radius: 8,
                        backgroundColor: TypeColors.of(type.name),
                      ),
                      label: Text(TypeColors.label(type.name, language)),
                      selected: filter.types.contains(type.name),
                      onSelected: (bool _) => ref
                          .read(catalogFilterProvider.notifier)
                          .toggleType(type.name),
                    ),
                  )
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
                  .map(
                    (int generation) => FilterChip(
                      label: Text('${AppStrings.generation} $generation'),
                      selected: filter.generations.contains(generation),
                      onSelected: (bool _) => ref
                          .read(catalogFilterProvider.notifier)
                          .toggleGeneration(generation),
                    ),
                  )
                  .toList(growable: false),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(AppStrings.applyFilters),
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
