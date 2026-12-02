import 'package:flutter/material.dart';

import '../../../app/localization/strings.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../core/widgets/pokemon_artwork.dart';
import '../domain/pokemon.dart';

/// Línea evolutiva completa. La recursión soporta cadenas con ramas (Eevee, Tyrogue, Wurmple…)
class EvolutionTree extends StatelessWidget {
  const EvolutionTree({
    required this.nodes,
    required this.currentPokemonId,
    required this.onSelect,
    this.language = 'es',
    super.key,
  });

  final List<EvolutionNode> nodes;

  /// Pokémon que se está viendo: se resalta en el árbol
  final int currentPokemonId;

  /// Abre el detalle de otra especie de la cadena
  final ValueChanged<int> onSelect;

  final String language;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (final EvolutionNode node in nodes)
          _Branch(
            node: node,
            currentPokemonId: currentPokemonId,
            language: language,
            onSelect: onSelect,
            isRoot: true,
          ),
      ],
    );
  }
}

class _Branch extends StatelessWidget {
  const _Branch({
    required this.node,
    required this.currentPokemonId,
    required this.language,
    required this.onSelect,
    this.isRoot = false,
  });

  final EvolutionNode node;
  final int currentPokemonId;
  final String language;
  final ValueChanged<int> onSelect;
  final bool isRoot;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isCurrent = node.pokemonId == currentPokemonId;
    final String requirement = _requirementLabel(node.requirement);
    final int? target = node.pokemonId;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (!isRoot && requirement.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 20, top: 2, bottom: 2),
            child: Row(
              children: <Widget>[
                Icon(
                  Icons.subdirectory_arrow_right,
                  size: 14,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    requirement,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: target == null || isCurrent ? null : () => onSelect(target),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            child: Row(
              children: <Widget>[
                _NodeArtwork(pokemonId: target, size: 56),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        _nodeName(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: isCurrent
                              ? FontWeight.w800
                              : FontWeight.w500,
                        ),
                      ),
                      if (node.types.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Wrap(
                            spacing: 4,
                            runSpacing: 4,
                            children: node.types
                                .map(
                                  (String type) =>
                                      TypeChip(type: type, dense: true),
                                )
                                .toList(growable: false),
                          ),
                        ),
                    ],
                  ),
                ),
                if (isCurrent)
                  Semantics(
                    label: AppStrings.evoCurrentForm,
                    child: Icon(
                      Icons.check_circle,
                      size: 18,
                      color: theme.colorScheme.primary,
                    ),
                  ),
              ],
            ),
          ),
        ),
        for (final EvolutionNode child in node.children)
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: _Branch(
              node: child,
              currentPokemonId: currentPokemonId,
              language: language,
              onSelect: onSelect,
            ),
          ),
      ],
    );
  }

  String _nodeName() {
    final String localized = node.localizedName(language);
    if (localized.isNotEmpty) return localized;
    return node.nameEs.isNotEmpty ? node.nameEs : node.nameEn;
  }
}

/// Imagen del nodo; si la especie no tiene forma por defecto se deja un hueco
/// del mismo tamaño para que la fila no cambie de alto
class _NodeArtwork extends StatelessWidget {
  const _NodeArtwork({required this.pokemonId, required this.size});

  final int? pokemonId;
  final double size;

  @override
  Widget build(BuildContext context) {
    final int? id = pokemonId;
    if (id != null) return PokemonArtwork(pokemonId: id, size: size);

    return SizedBox(
      width: size,
      height: size,
      child: Icon(
        Icons.help_outline,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}

/// Requisito de evolución ya en lenguaje natural
String _requirementLabel(EvolutionRequirement? requirement) {
  if (requirement == null) return '';

  final List<String> parts = <String>[
    if (requirement.minLevel != null) AppStrings.evoLevel(requirement.minLevel!),
    if (requirement.item != null && requirement.item!.isNotEmpty)
      _humanize(requirement.item!),
    if (requirement.heldItem != null && requirement.heldItem!.isNotEmpty)
      AppStrings.evoHeldItem(_humanize(requirement.heldItem!)),
    if (requirement.minHappiness != null)
      AppStrings.evoHappiness(requirement.minHappiness!),
    if (requirement.timeOfDay != null && requirement.timeOfDay!.isNotEmpty)
      AppStrings.evoTimeOfDay(requirement.timeOfDay!),
    if (requirement.needsRain) AppStrings.evoRain,
    if (requirement.upsideDown) AppStrings.evoUpsideDown,
    if (requirement.location != null && requirement.location!.isNotEmpty)
      _humanize(requirement.location!),
    if (requirement.knownMove != null && requirement.knownMove!.isNotEmpty)
      AppStrings.evoKnownMove(_humanize(requirement.knownMove!)),
  ];

  /// Solo se nombra el disparador cuando no hay ningún detalle que mostrar
  if (parts.isEmpty && requirement.trigger != 'level-up') {
    parts.add(_humanize(requirement.trigger));
  }

  return parts.join(' · ');
}

String _humanize(String value) {
  final String clean = value.replaceAll('-', ' ').trim();
  if (clean.isEmpty) return clean;
  return '${clean[0].toUpperCase()}${clean.substring(1)}';
}
