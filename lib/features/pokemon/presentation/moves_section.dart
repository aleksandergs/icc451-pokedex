import 'package:flutter/material.dart';

import '../../../app/localization/strings.dart';
import '../../../core/widgets/common_widgets.dart';
import '../domain/pokemon.dart';

/// Movimientos del Pokémon agrupados por método de aprendizaje
/// La lista interna está virtualizada: solo se construyen las filas visibles
/// aunque el *version group* tenga más de 200 movimientos
class MovesSection extends StatefulWidget {
  const MovesSection({required this.moves, super.key});

  final List<PokemonMove> moves;

  @override
  State<MovesSection> createState() => _MovesSectionState();
}

class _MovesSectionState extends State<MovesSection> {
  /// Orden de presentación de los métodos
  static const List<String> _methods = <String>[
    'level-up',
    'machine',
    'tutor',
    'egg',
    'other',
  ];

  String? _method;

  List<String> get _available => _methods
      .where(
        (String method) =>
            widget.moves.any((PokemonMove move) => move.method == method),
      )
      .toList(growable: false);

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<String> available = _available;

    if (available.isEmpty) {
      return Text(
        AppStrings.detailMovesEmpty,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }

    /// El método elegido sobrevive al llegar nuevos movimientos, si desaparece
    /// se cae al primero disponible en lugar de mostrar la lista vacía
    final String selected = _method != null && available.contains(_method)
        ? _method!
        : available.first;

    final List<PokemonMove> filtered =
        widget.moves
            .where((PokemonMove move) => move.method == selected)
            .toList(growable: false)
          ..sort((PokemonMove a, PokemonMove b) {
            final int byLevel = a.level.compareTo(b.level);
            return byLevel != 0 ? byLevel : a.name.compareTo(b.name);
          });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            for (final String method in available)
              ChoiceChip(
                label: Text(
                  '${AppStrings.moveMethodLabel(method)} '
                  '(${widget.moves.where((PokemonMove m) => m.method == method).length})',
                ),
                selected: method == selected,
                onSelected: (bool _) => setState(() => _method = method),
              ),
          ],
        ),
        const SizedBox(height: 12),

        /// Altura fija: en un `CustomScrollView` una lista anidada sin altura
        /// no puede virtualizar
        SizedBox(
          height: 340,
          child: filtered.isEmpty
              ? Center(
                  child: Text(
                    AppStrings.detailMovesEmpty,
                    style: theme.textTheme.bodySmall,
                  ),
                )
              : ListView.separated(
                  /// `primary: false` evita que la lista interna se apropie del
                  /// `PrimaryScrollController` del `Scaffold`, que ya usa el
                  /// `CustomScrollView` de la pantalla
                  primary: false,
                  itemCount: filtered.length,
                  separatorBuilder: (BuildContext context, int _) =>
                      const Divider(height: 1),
                  itemBuilder: (BuildContext context, int index) => _MoveTile(
                    move: filtered[index],
                    showLevel: selected == 'level-up',
                  ),
                ),
        ),
      ],
    );
  }
}

class _MoveTile extends StatelessWidget {
  const _MoveTile({required this.move, required this.showLevel});

  final PokemonMove move;
  final bool showLevel;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Semantics(
      label: '${move.displayName}, ${AppStrings.moveMethodLabel(move.method)}',
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                if (showLevel)
                  SizedBox(
                    width: 46,
                    child: Text(
                      '${AppStrings.detailLevel}${move.level}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                Expanded(
                  child: Text(
                    move.displayName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                TypeChip(type: move.typeName, dense: true),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(left: showLevel ? 46 : 0, top: 2),
              child: Text(
                '${AppStrings.detailPower} ${move.power ?? AppStrings.detailValueNone}'
                ' · ${AppStrings.detailPp} ${move.pp ?? AppStrings.detailValueNone}'
                ' · ${AppStrings.detailAccuracy} '
                '${move.accuracy ?? AppStrings.detailValueNone}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
