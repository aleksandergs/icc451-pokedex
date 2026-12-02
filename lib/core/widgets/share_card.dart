import 'package:flutter/material.dart';

import '../../app/localization/strings.dart';
import '../../app/theme/theme.dart';
import '../../features/pokemon/domain/pokemon.dart';
import 'pokemon_artwork.dart';

/// Tarjeta que se exporta como PNG al compartir
/// Se compone aparte de la pantalla, con tamaño y colores propios, para que la imagen no dependa del scroll,
/// del tema oscuro activo ni del recorte del dispositivo. Todas las dimensiones son fijas: el PNG sale igual siempre.
class ShareCard extends StatelessWidget {
  const ShareCard({
    required this.summary,
    required this.stats,
    required this.language,
    this.shiny = false,
    super.key,
  });

  final PokemonSummary summary;

  /// Estadísticas base; vacío si el detalle aún no se descargó
  final PokemonStats stats;
  final String language;
  final bool shiny;

  /// Tamaño lógico de la tarjeta: se multiplica por el `pixelRatio` al capturar
  static const double width = 420;
  static const double height = 560;

  Color get _accent => summary.types.isEmpty
      ? TypeColors.of('normal')
      : TypeColors.of(summary.types.first.name);

  @override
  Widget build(BuildContext context) {
    /// Estilo propio, sin heredar el tema: la imagen debe verse igual en claro
    /// y en oscuro, y compartirse legible fuera de la app
    final TextTheme text = Typography.blackMountainView;

    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: _accent, width: 3),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text(
                    summary.formattedDex,
                    style: text.titleMedium?.copyWith(
                      color: Colors.black54,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  if (summary.isLegendary || summary.isMythical)
                    _Badge(
                      label: summary.isLegendary
                          ? AppStrings.shareCardLegendary
                          : AppStrings.shareCardMythical,
                      color: _accent,
                      textTheme: text,
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                summary.localizedName(language),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: <Widget>[
                  for (final PokeType type in summary.types)
                    _Badge(
                      label: type.name,
                      color: TypeColors.of(type.name),
                      textTheme: text,
                      filled: true,
                    ),
                ],
              ),

              /// Fondo con el color del tipo: da contraste al arte sin recortarlo
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: <Color>[
                        _accent.withValues(alpha: 0.22),
                        Colors.white,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Center(
                    child: PokemonArtwork(
                      pokemonId: summary.id,
                      size: 210,
                      shiny: shiny,
                    ),
                  ),
                ),
              ),

              if (stats.total > 0)
                Row(
                  children: <Widget>[
                    for (final String key in PokemonStats.order)
                      Expanded(
                        child: _StatCell(
                          label: AppStrings.statLabel(key),
                          value: stats.value(key),
                          textTheme: text,
                          color: _accent,
                        ),
                      ),
                  ],
                ),
              if (stats.total > 0) const SizedBox(height: 10),
              Divider(color: _accent.withValues(alpha: 0.25), height: 1),
              const SizedBox(height: 10),
              Row(
                children: <Widget>[
                  Icon(Icons.catching_pokemon, size: 16, color: _accent),
                  const SizedBox(width: 6),
                  Text(
                    AppStrings.appTitle,
                    style: text.labelMedium?.copyWith(
                      color: Colors.black54,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  /// El pie debe caber aunque la fecha sea larga o el texto se
                  /// traduzca por algo más extenso
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      sharedOnLabel(),
                      textAlign: TextAlign.end,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.labelSmall?.copyWith(color: Colors.black38),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Fecha corta del dispositivo, para que la imagen se sepa cuándo se generó
  static String sharedOnLabel() {
    final DateTime now = DateTime.now();
    final String day = now.day.toString().padLeft(2, '0');
    final String month = now.month.toString().padLeft(2, '0');
    return AppStrings.shareCardFooter('$day/$month/${now.year}');
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.color,
    required this.textTheme,
    this.filled = false,
  });

  final String label;
  final Color color;
  final TextTheme textTheme;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: filled ? color : color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        label.toUpperCase(),
        style: textTheme.labelSmall?.copyWith(
          color: filled ? TypeColors.onColor(label) : Colors.black87,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.label,
    required this.value,
    required this.textTheme,
    required this.color,
  });

  final String label;
  final int value;
  final TextTheme textTheme;
  final Color color;

  @override
  Widget build(BuildContext context) {
    /// Se abrevia la etiqueta para que seis columnas quepan en 380 px
    final String short = label.length > 5 ? label.substring(0, 5) : label;

    return Column(
      children: <Widget>[
        Text(
          '$value',
          style: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          short,
          maxLines: 1,
          overflow: TextOverflow.clip,
          style: textTheme.labelSmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

