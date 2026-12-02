import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/localization/strings.dart';
import '../../../app/providers.dart';
import '../../../app/theme/theme.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../core/widgets/pokemon_artwork.dart';
import '../../../core/widgets/share_card.dart';
import '../../../core/widgets/share_card_host.dart';
import '../../../core/widgets/share_card_service.dart';

import '../../favorites/presentation/favorite_button.dart';
import '../domain/pokemon.dart';
import 'detail_sections.dart';
import 'evolution_tree.dart';
import 'moves_section.dart';

/// Detalle completo de un Pokémon
/// Se pinta desde la base local: `summaryProvider` da nombre, tipos y estadísticas desde el
/// primer frame y `syncDetail` se lanza después, sin bloquear la navegación
class DetailPage extends ConsumerStatefulWidget {
  const DetailPage({
    required this.pokemonId,
    this.summary,
    this.heroTag,
    super.key,
  });

  final int pokemonId;

  /// Resumen ya cargado en la pantalla anterior: evita un frame vacío
  final PokemonSummary? summary;

  /// Etiqueta del `Hero` compartido con la tarjeta de origen
  final String? heroTag;

  static Future<void> open(
    BuildContext context, {
    required PokemonSummary pokemon,
    String? heroTag,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext _) => DetailPage(
          pokemonId: pokemon.id,
          summary: pokemon,
          heroTag: heroTag,
        ),
      ),
    );
  }

  @override
  ConsumerState<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends ConsumerState<DetailPage> {
  bool _shiny = false;
  bool _requesting = false;

  /// Clave del `RepaintBoundary` de la tarjeta que se exporta como PNG.
  /// La tarjeta se mantiene fuera de la vista (ver `ShareCardHost`), así que no
  /// hay que esperar a que el usuario haga scroll hasta ella.
  final GlobalKey _shareKey = GlobalKey();
  bool _sharing = false;

  @override
  void initState() {
    super.initState();

    /// Fuera del primer frame: el usuario ya está leyendo lo que hay en local
    WidgetsBinding.instance.addPostFrameCallback(
      (Duration _) => _refreshDetail(),
    );
  }

  /// Descarga el detalle o, si ya estaba, verifica que ni el remoto ni un
  /// cambio hecho por fuera de la app lo hayan desviado
  Future<void> _refreshDetail() async {
    if (_requesting) return;

    /// Sin servicio no hay nada que pedir: la detección local por hash ya se hizo al leer la fila
    final bool canAttempt =
        ref.read(syncStateProvider).value?.canAttemptRemote ?? true;
    if (!canAttempt) return;

    _requesting = true;
    final counter = ref.read(syncServiceProvider);
    final repository = ref.read(pokemonRepositoryProvider);
    try {
      final bool synced =
          ref
              .read(detailProvider(widget.pokemonId))
              .value
              ?.summary
              .detailSynced ??
          false;

      await counter.track(
        () => synced
            ? repository.verifyIntegrity(pokemonIds: <int>[widget.pokemonId])
            : repository.syncDetail(widget.pokemonId),
      );
    } on Object catch (error) {
      /// Un fallo remoto no rompe la vista: se siguen mostrando los datos guardados
      debugPrint('[Pokedex][detalle] $error');
    } finally {
      _requesting = false;
    }
  }

  void _openRelated(int pokemonId) {
    if (pokemonId == widget.pokemonId) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext _) => DetailPage(
          pokemonId: pokemonId,

          /// Etiqueta distinta a la de las tarjetas: si no, el `Hero` del detalle anterior y el nuevo comparten id
          heroTag: 'evo-$pokemonId',
        ),
      ),
    );
  }

  /// Compone la tarjeta fuera de pantalla, la captura y la comparte
  Future<void> _share(
    PokemonSummary summary,
    PokemonDetail? detail,
    String language,
  ) async {
    if (_sharing) return;
    setState(() => _sharing = true);

    /// En escritorio el aviso final puede ser una ruta, así que se guarda el
    /// messenger antes de cualquier `await` que pueda desmontar el contexto
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    try {
      final ShareResult result = await const ShareCardService().shareBoundary(
        _shareKey,
        fileNamePrefix: 'pokemon-${summary.id}',
        text: AppStrings.shareText(
          summary.localizedName(language),
          summary.formattedDex,
        ),
      );
      if (!mounted) return;

      switch (result.outcome) {
        case ShareOutcome.shared:
          /// La hoja del sistema ya da su propio feedback
          break;
        case ShareOutcome.savedToFile:
          messenger.showSnackBar(
            SnackBar(
              content: Text(AppStrings.shareSavedTo(result.path ?? '')),
              action: SnackBarAction(
                label: AppStrings.shareDismiss,
                onPressed: messenger.hideCurrentSnackBar,
              ),
            ),
          );
        case ShareOutcome.failed:
          messenger.showSnackBar(
            SnackBar(content: Text(AppStrings.shareFailed)),
          );
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final String language = Localizations.localeOf(context).languageCode;

    final AsyncValue<PokemonSummary?> summaryAsync = ref.watch(
      summaryProvider(widget.pokemonId),
    );
    final PokemonSummary? summary = summaryAsync.value ?? widget.summary;
    final PokemonDetail? detail = ref
        .watch(detailProvider(widget.pokemonId))
        .value;
    final bool? favoriteFromStream = ref
        .watch(favoriteIdsProvider)
        .value
        ?.contains(widget.pokemonId);

    if (summary == null) {
      return Scaffold(
        appBar: AppBar(),
        body: summaryAsync.isLoading
            ? const Center(child: CircularProgressIndicator())
            : EmptyState(
                icon: Icons.cloud_off_outlined,
                title: AppStrings.noResultsTitle,
                message: AppStrings.detailNotLocal,
              ),
      );
    }

    final bool isFavorite = favoriteFromStream ?? summary.isFavorite;
    final bool hasDetail = detail?.summary.detailSynced ?? false;
    final bool canAttempt =
        ref.watch(syncStateProvider).value?.canAttemptRemote ?? true;

    final Color accent = summary.types.isEmpty
        ? theme.colorScheme.primary
        : TypeColors.of(summary.types.first.name);
    final Color onAccent = summary.types.isEmpty
        ? theme.colorScheme.onPrimary
        : TypeColors.onColor(summary.types.first.name);

    return Scaffold(
      body: Stack(
        children: <Widget>[
          RefreshIndicator(
            onRefresh: _refreshDetail,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: <Widget>[
                SliverAppBar(
                  pinned: true,
                  /// Se escala con el texto del sistema: al 200% el
                  /// número y los tipos de la cabecera necesitan más alto
                  expandedHeight: 300 * _headerScale(context),
                  backgroundColor: accent,
                  foregroundColor: onAccent,

                  /// El nombre vive en la barra (no en el `FlexibleSpaceBar`) para
                  /// que se lea igual desplegada y plegada
                  title: Text(
                    summary.localizedName(language),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  actions: <Widget>[
                    if (_sharing)
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Center(
                          child: SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      )
                    else
                      IconButton(
                        tooltip: AppStrings.share,
                        onPressed: () => _share(summary, detail, language),
                        icon: const Icon(Icons.ios_share),
                      ),
                    IconButton(
                      tooltip: _shiny
                          ? AppStrings.detailNormalArtwork
                          : AppStrings.detailShiny,
                      onPressed: () => setState(() => _shiny = !_shiny),
                      icon: Icon(
                        _shiny ? Icons.auto_awesome : Icons.auto_awesome_outlined,
                      ),
                    ),
                    FavoriteButton(
                      pokemonId: summary.id,
                      isFavorite: isFavorite,
                      color: onAccent,
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: _DetailHeader(
                      summary: summary,
                      shiny: _shiny,
                      heroTag: widget.heroTag,
                      accent: accent,
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildListDelegate(<Widget>[
                    const SizedBox(height: 12),
                    if (!hasDetail)
                      _DownloadNotice(
                        onRetry: canAttempt ? _refreshDetail : null,
                      ),
                    ..._buildSections(detail, language),
                    const SizedBox(height: 24),
                  ]),
                ),
              ],
            ),
          ),

          /// La tarjeta que se exporta se compone aquí, ya maquetada y con
          /// tamaño propio, pero fuera de la vista: así el PNG sale completo
          /// sin depender del scroll.
          ShareCardHost(
            boundaryKey: _shareKey,
            child: ShareCard(
              summary: summary,
              stats: detail?.stats ?? const PokemonStats(<String, int>{}),
              language: language,
              shiny: _shiny,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildSections(PokemonDetail? detail, String language) {
    if (detail == null) return const <Widget>[];
    final bool synced = detail.summary.detailSynced;

    return <Widget>[
      /// Las estadísticas llegan con el índice del catálogo, así que se ven
      /// incluso sin haber descargado el detalle
      if (detail.stats.total > 0)
        SectionCard(
          title: AppStrings.detailStats,
          icon: Icons.bar_chart,
          child: StatBars(stats: detail.stats),
        ),
      if (synced && detail.abilities.isNotEmpty)
        SectionCard(
          title: AppStrings.detailAbilities,
          icon: Icons.psychology_outlined,
          child: AbilityList(abilities: detail.abilities, language: language),
        ),
      if (synced)
        SectionCard(
          title: AppStrings.detailMatchups,
          icon: Icons.shield_outlined,
          child: MatchupSection(matchups: detail.matchups),
        ),
      SectionCard(
        title: AppStrings.detailMetadata,
        icon: Icons.info_outline,
        child: MetadataSection(detail: detail, language: language),
      ),
      if (synced && detail.variants.length > 1)
        SectionCard(
          title: AppStrings.detailForms,
          icon: Icons.style_outlined,
          child: _VariantPicker(
            variants: detail.variants,
            currentId: widget.pokemonId,
            speciesName: detail.summary.name,
            onSelect: _openRelated,
          ),
        ),
      if (synced)
        SectionCard(
          title: AppStrings.detailEvolution,
          icon: Icons.account_tree_outlined,
          child: detail.evolution.isEmpty
              ? _EmptyNote(message: AppStrings.detailNoEvolution)
              : EvolutionTree(
                  nodes: detail.evolution,
                  currentPokemonId: widget.pokemonId,
                  language: language,
                  onSelect: _openRelated,
                ),
        ),
      if (synced)
        SectionCard(
          title: detail.versionGroup == null
              ? AppStrings.detailMoves
              : '${AppStrings.detailMoves} · ${AppStrings.detailGames} '
                    '${detail.versionGroup}',
          icon: Icons.sports_martial_arts,
          child: MovesSection(
            moves: detail.moves,
            versionGroup: detail.versionGroup,
          ),
        ),
    ];
  }
}

/// Cabecera con la imagen, el número y los tipos sobre el color del Pokémon
class _DetailHeader extends StatelessWidget {
  const _DetailHeader({
    required this.summary,
    required this.shiny,
    required this.accent,
    this.heroTag,
  });

  final PokemonSummary summary;
  final bool shiny;
  final Color accent;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    final Widget artwork = PokemonArtwork(
      pokemonId: summary.id,
      size: 150,
      shiny: shiny,
    );
    final String? tag = heroTag;

    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,

              /// Termina en el color de superficie para que el número y los
              /// tipos se lean con los colores del tema
              colors: <Color>[
                accent,
                Color.lerp(accent, theme.colorScheme.surface, 0.85)!,
                theme.colorScheme.surface,
              ],
              stops: const <double>[0, 0.55, 1],
            ),
          ),
        ),
        Positioned(
          top: kToolbarHeight + 8,
          left: 0,
          right: 0,
          child: Center(
            child: tag == null ? artwork : Hero(tag: tag, child: artwork),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 16,
          child: Row(
            children: <Widget>[
              Text(
                summary.formattedDex,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  alignment: WrapAlignment.end,
                  children: summary.types
                      .map(
                        (PokeType type) =>
                            TypeChip(type: type.name, dense: true),
                      )
                      .toList(growable: false),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Aviso de que el detalle todavía no está descargado
class _DownloadNotice extends StatelessWidget {
  const _DownloadNotice({required this.onRetry});

  final Future<void> Function()? onRetry;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      color: theme.colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(
                  Icons.cloud_download_outlined,
                  size: 18,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    AppStrings.detailNotSynced,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              AppStrings.detailNotSyncedMessage,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            if (onRetry != null)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh),
                  label: Text(AppStrings.retry),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Selector de formas alternativas (Alolan, Mega…)
class _VariantPicker extends StatelessWidget {
  const _VariantPicker({
    required this.variants,
    required this.currentId,
    required this.speciesName,
    required this.onSelect,
  });

  final List<PokemonFormOption> variants;
  final int currentId;
  final String speciesName;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: <Widget>[
        for (final PokemonFormOption variant in variants)
          ChoiceChip(
            label: Text(
              variant.isDefault
                  ? AppStrings.detailFormDefault
                  : variant.labelFor(speciesName),
            ),
            selected: variant.id == currentId,
            onSelected: (bool _) => onSelect(variant.id),
          ),
      ],
    );
  }
}

/// Texto de estado vacío dentro de una sección del detalle
class _EmptyNote extends StatelessWidget {
  const _EmptyNote({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Text(
      message,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

double _headerScale(BuildContext context) =>
    MediaQuery.textScalerOf(context).scale(1).clamp(1, 2);
