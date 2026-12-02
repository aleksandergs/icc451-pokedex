import 'package:flutter/material.dart';

import '../../../app/localization/strings.dart';
import '../../../core/widgets/common_widgets.dart';
import '../domain/pokemon.dart';

/// Movimientos del Pokémon agrupados por método de aprendizaje
/// La lista interna está virtualizada: solo se construyen las filas visibles
/// aunque el *version group* tenga más de 200 movimientos
class MovesSection extends StatefulWidget {
  const MovesSection({required this.moves, this.versionGroup, super.key});

  final List<PokemonMove> moves;

  /// Grupo de versiones del que provienen los movimientos
  final String? versionGroup;

  @override
  State<MovesSection> createState() => _MovesSectionState();
}

enum _MoveSort { level, name }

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

  /// Por defecto se ordena por nivel, que es el orden natural de aprendizaje
  _MoveSort _sort = _MoveSort.level;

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
            /// Orden por nivel: nivel ascendente y, a igual nivel, nombre.
            /// Orden por nombre: alfabético y, a igual nombre, nivel.
            final int primary = _sort == _MoveSort.level
                ? a.level.compareTo(b.level)
                : a.displayName.compareTo(b.displayName);
            if (primary != 0) return primary;
            return _sort == _MoveSort.level
                ? a.displayName.compareTo(b.displayName)
                : a.level.compareTo(b.level);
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
        const SizedBox(height: 8),

        /// Orden por nivel o por nombre, elegible por el usuario
        Row(
          children: <Widget>[
            if (widget.versionGroup != null)
              Expanded(
                child: Text(
                  '${AppStrings.detailGames} ${widget.versionGroup}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              )
            else
              const Spacer(),
            _SortToggle(
              sort: _sort,
              onChanged: (_MoveSort next) => setState(() => _sort = next),
            ),
          ],
        ),
        const SizedBox(height: 8),

        /// Altura fija: en un `CustomScrollView` una lista anidada sin altura
        /// no puede virtualizar. Se escala con el texto del sistema
        /// para que al 200% sigan cabiendo las filas sin recortarse.
        SizedBox(
          height: _listHeight(context),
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

/// Alterna entre ordenar por nivel o por nombre
class _SortToggle extends StatelessWidget {
  const _SortToggle({required this.sort, required this.onChanged});

  final _MoveSort sort;
  final ValueChanged<_MoveSort> onChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<_MoveSort>(
      showSelectedIcon: false,
      style: const ButtonStyle(
        visualDensity: VisualDensity.compact,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      segments: <ButtonSegment<_MoveSort>>[
        ButtonSegment<_MoveSort>(
          value: _MoveSort.level,
          label: Text(AppStrings.detailMovesOrderLevel),
        ),
        ButtonSegment<_MoveSort>(
          value: _MoveSort.name,
          label: Text(AppStrings.detailMovesOrderName),
        ),
      ],
      selected: <_MoveSort>{sort},
      onSelectionChanged: (Set<_MoveSort> selection) =>
          onChanged(selection.first),
    );
  }
}

double _listHeight(BuildContext context) {
  /// altura mínima para que no se recorten las filas
  const double baseHeight = 340;
  final double scale = MediaQuery.textScalerOf(context).scale(1).clamp(1, 2);
  return baseHeight * scale;
}
