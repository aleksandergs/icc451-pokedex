import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/localization/strings.dart';
import '../../../app/providers.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../../core/widgets/pokemon_artwork.dart';
import '../domain/trivia.dart';
import '../domain/trivia_repository.dart';

/// Trivia offline: silueta + cuatro nombres, 15 s por pregunta y bonus de tiempo
class TriviaPage extends ConsumerStatefulWidget {
  const TriviaPage({super.key});

  @override
  ConsumerState<TriviaPage> createState() => _TriviaPageState();
}

class _TriviaPageState extends ConsumerState<TriviaPage> {
  Timer? _timer;

  /// Preguntas de la partida actual, vacío mientras no se juega
  List<TriviaQuestion> _questions = const <TriviaQuestion>[];

  int _index = 0;
  int _score = 0;
  int _correct = 0;
  int _streak = 0;
  int _bestStreak = 0;
  int _remaining = TriviaRepository.secondsPerQuestion;

  /// `null` mientras no se ha respondido; `-1` si se agotó el tiempo
  int? _selectedId;

  bool _loading = false;
  bool _finished = false;
  bool _saving = false;
  String? _error;

  DateTime _startedAt = DateTime.now();
  final List<TriviaAnswerRecord> _answers = <TriviaAnswerRecord>[];
  List<TriviaAchievement> _unlocked = const <TriviaAchievement>[];

  TriviaQuestion get _current => _questions[_index];
  bool get _playing => _questions.isNotEmpty && !_finished;
  bool get _answered => _selectedId != null;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _startGame() async {
    _timer?.cancel();
    setState(() {
      _loading = true;
      _error = null;
      _finished = false;
      _questions = const <TriviaQuestion>[];
      _index = 0;
      _score = 0;
      _correct = 0;
      _streak = 0;
      _bestStreak = 0;
      _answers.clear();
      _unlocked = const <TriviaAchievement>[];
      _selectedId = null;
    });

    final String language = Localizations.localeOf(context).languageCode;
    try {
      final List<TriviaQuestion> game = await ref
          .read(triviaRepositoryProvider)
          .buildGame(languageCode: language);
      if (!mounted) return;

      setState(() {
        _loading = false;
        _questions = game;
        _startedAt = DateTime.now();
        _remaining = TriviaRepository.secondsPerQuestion;
      });

      if (game.isNotEmpty) _startTimer();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = AppStrings.triviaError;
      });
      debugPrint('[Pokedex][trivia] $error');
    }
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _remaining = TriviaRepository.secondsPerQuestion);

    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      /// Se agotó el tiempo: cuenta como fallo, igual que no responder
      if (_remaining <= 1) {
        timer.cancel();
        _answer(null);
        return;
      }
      setState(() => _remaining -= 1);
    });
  }

  void _answer(int? pokemonId) {
    if (_answered || !_playing) return;
    _timer?.cancel();

    final bool isCorrect = _current.isCorrect(pokemonId);

    setState(() {
      _selectedId = pokemonId ?? -1;
      if (isCorrect) {
        /// Puntos base más un punto por segundo restante
        _score += TriviaRepository.basePoints + _remaining;
        _correct += 1;
        _streak += 1;
        if (_streak > _bestStreak) _bestStreak = _streak;
      } else {
        _streak = 0;
      }
    });

    _answers.add(
      TriviaAnswerRecord(
        pokemonId: pokemonId,
        correct: isCorrect,
        answeredAt: DateTime.now(),
      ),
    );
  }

  Future<void> _next() async {
    if (!_answered) return;

    if (_index + 1 < _questions.length) {
      setState(() {
        _index += 1;
        _selectedId = null;
      });
      _startTimer();
      return;
    }
    await _finish();
  }

  Future<void> _finish() async {
    _timer?.cancel();
    setState(() {
      _saving = true;
      _finished = true;
    });

    try {
      final List<TriviaAchievement> unlocked = await ref
          .read(triviaRepositoryProvider)
          .saveResult(
            score: _score,
            correctAnswers: _correct,
            totalQuestions: _questions.length,
            duration: DateTime.now().difference(_startedAt),
            bestStreak: _bestStreak,
            answers: List<TriviaAnswerRecord>.of(_answers),
          );
      if (!mounted) return;
      setState(() {
        _saving = false;
        _unlocked = unlocked;
      });

      /// El ranking y los logros se refrescan solos: ambos escuchan la base
      ref.invalidate(triviaAvailabilityProvider);
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      debugPrint('[Pokedex][trivia] no se pudo guardar: $error');
    }
  }

  void _backToLobby() {
    _timer?.cancel();
    setState(() {
      _finished = false;
      _loading = false;
      _error = null;
      _questions = const <TriviaQuestion>[];
      _index = 0;
      _selectedId = null;
      _unlocked = const <TriviaAchievement>[];
    });
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<int> available = ref.watch(triviaAvailabilityProvider);

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.triviaTab)),
      body: switch (available) {
        AsyncValue<int>(isLoading: true, value: null) => const Center(
          child: CircularProgressIndicator(),
        ),
        AsyncValue<int>(hasError: true) => ErrorState(
          title: AppStrings.triviaError,
          message: AppStrings.errorLocal,
          retryLabel: AppStrings.retry,
          onRetry: () => ref.invalidate(triviaAvailabilityProvider),
          icon: Icons.storage_outlined,
        ),
        _ when (available.value ?? 0) < TriviaRepository.minimumPokemon =>
          EmptyState(
            icon: Icons.quiz_outlined,
            title: AppStrings.triviaNotEnoughTitle,
            message: AppStrings.triviaNotEnoughMessage(
              TriviaRepository.minimumPokemon,
            ),
            actionLabel: AppStrings.retry,
            onAction: () => ref.invalidate(triviaAvailabilityProvider),
          ),
        _ => _buildContent(context),
      },
    );
  }

  Widget _buildContent(BuildContext context) {
    if (_loading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(AppStrings.triviaPreparing),
          ],
        ),
      );
    }

    if (_error != null) {
      return ErrorState(
        title: AppStrings.triviaError,
        message: _error!,
        retryLabel: AppStrings.retry,
        onRetry: _startGame,
        icon: Icons.quiz_outlined,
      );
    }

    if (_finished) return _buildSummary(context);
    if (!_playing) return _buildLobby(context);

    return _buildQuestion(context);
  }

  // ------------------------------- Lobby ----------------------------------

  Widget _buildLobby(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<TriviaResult> ranking =
        ref.watch(triviaRankingProvider).value ?? const <TriviaResult>[];
    final List<TriviaAchievement> achievements =
        ref.watch(triviaAchievementsProvider).value ??
        const <TriviaAchievement>[];
    final String language = Localizations.localeOf(context).languageCode;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: <Widget>[
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Icon(Icons.quiz_outlined, color: theme.colorScheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        AppStrings.triviaWhatIsIt,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  AppStrings.triviaRules(
                    TriviaRepository.questionsPerGame,
                    TriviaRepository.secondsPerQuestion,
                    TriviaRepository.basePoints,
                  ),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _startGame,
                  icon: const Icon(Icons.play_arrow),
                  label: Text(AppStrings.triviaStart),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _RankingSection(ranking: ranking),
        const SizedBox(height: 12),
        _AchievementsSection(unlocked: achievements, language: language),
      ],
    );
  }

  // ------------------------------ Pregunta --------------------------------

  Widget _buildQuestion(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final TriviaQuestion question = _current;
    final bool correct = question.isCorrect(
      _selectedId == -1 ? null : _selectedId,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                AppStrings.triviaQuestionOf(_index + 1, _questions.length),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            _TimerBadge(remaining: _remaining),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: (_index + (_answered ? 1 : 0)) / _questions.length,
          minHeight: 6,
          borderRadius: BorderRadius.circular(999),
        ),
        const SizedBox(height: 16),

        /// Silueta mientras no se responde, arte normal después, para que el
        /// usuario vea a quién estaba adivinando
        Card(
          child: SizedBox(
            height: 210,
            child: Center(
              child: PokemonArtwork(
                key: ValueKey<int>(question.pokemonId),
                pokemonId: question.pokemonId,
                size: 160,
                silhouette: !_answered,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,

          /// La altura de cada opción crece con el texto del sistema,
          /// con una relación fija al 200% el nombre se recortaba
          mainAxisExtent: 56 * _textScale(context),
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          children: <Widget>[
            for (final TriviaOption option in question.options)
              _OptionButton(
                label: option.label,
                state: _optionState(option, question),
                onPressed: _answered ? null : () => _answer(option.pokemonId),
              ),
          ],
        ),

        if (_answered) ...<Widget>[
          const SizedBox(height: 16),
          Text(
            correct
                ? AppStrings.triviaCorrect
                : (_selectedId == -1
                      ? AppStrings.triviaTimeUp
                      : AppStrings.triviaWrong),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: correct
                  ? theme.colorScheme.primary
                  : theme.colorScheme.error,
            ),
          ),
          if (!correct)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                AppStrings.triviaCorrectAnswer(question.correctLabel),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _next,
            icon: const Icon(Icons.arrow_forward),
            label: Text(
              _index + 1 < _questions.length
                  ? AppStrings.triviaNext
                  : AppStrings.triviaFinish,
            ),
          ),
        ],

        const SizedBox(height: 16),
        Row(
          children: <Widget>[
            _Stat(label: AppStrings.triviaScore, value: '$_score'),
            _Stat(label: AppStrings.triviaAccuracy, value: '$_correct'),
            _Stat(label: AppStrings.triviaStreak, value: '$_streak'),
          ],
        ),
      ],
    );
  }

  _OptionState _optionState(TriviaOption option, TriviaQuestion question) {
    if (!_answered) return _OptionState.idle;
    if (option.pokemonId == question.pokemonId) return _OptionState.correct;
    if (option.pokemonId == _selectedId) return _OptionState.wrong;
    return _OptionState.dimmed;
  }

  // ------------------------------ Resumen ---------------------------------

  Widget _buildSummary(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<TriviaResult> ranking =
        ref.watch(triviaRankingProvider).value ?? const <TriviaResult>[];

    /// El apartado de logros debe seguir visible al terminar la partida, no
    /// solo los recién desbloqueados de `_unlocked`
    final List<TriviaAchievement> achievements =
        ref.watch(triviaAchievementsProvider).value ??
        const <TriviaAchievement>[];
    final String language = Localizations.localeOf(context).languageCode;
    final int percent = _questions.isEmpty
        ? 0
        : ((_correct / _questions.length) * 100).round();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: <Widget>[
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  AppStrings.triviaResultTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '$_score ${AppStrings.triviaScore.toLowerCase()}',
                  style: theme.textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$_correct/${_questions.length} · $percent% · '
                  '${AppStrings.triviaBestStreak.toLowerCase()} $_bestStreak',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                if (_unlocked.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 16),
                  Text(
                    AppStrings.triviaUnlockedTitle,
                    style: theme.textTheme.labelLarge,
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      for (final TriviaAchievement achievement in _unlocked)
                        Chip(
                          avatar: const Icon(Icons.emoji_events, size: 18),
                          label: Text(achievement.titleFor(language)),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 16),
                if (_saving)
                  const LinearProgressIndicator(minHeight: 2)
                else
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      FilledButton.icon(
                        onPressed: _startGame,
                        icon: const Icon(Icons.replay),
                        label: Text(AppStrings.triviaPlayAgain),
                      ),

                      /// Sin esta salida la antesala —donde viven el ranking y
                      /// los logros— solo se veía reabriendo la app
                      OutlinedButton.icon(
                        onPressed: _backToLobby,
                        icon: const Icon(Icons.home_outlined),
                        label: Text(AppStrings.triviaBackToStart),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _RankingSection(ranking: ranking),
        const SizedBox(height: 12),
        _AchievementsSection(unlocked: achievements, language: language),
      ],
    );
  }
}

enum _OptionState { idle, correct, wrong, dimmed }

class _TimerBadge extends StatelessWidget {
  const _TimerBadge({required this.remaining});

  final int remaining;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool urgent = remaining <= 5;

    return Semantics(
      label: AppStrings.triviaSeconds(remaining),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: urgent
              ? theme.colorScheme.errorContainer
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.timer_outlined,
              size: 16,
              color: urgent
                  ? theme.colorScheme.onErrorContainer
                  : theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 4),
            Text(
              AppStrings.triviaSeconds(remaining),
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: urgent
                    ? theme.colorScheme.onErrorContainer
                    : theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Botón de opción con el estado de la corrección (color + icono, nunca solo color)
class _OptionButton extends StatelessWidget {
  const _OptionButton({
    required this.label,
    required this.state,
    required this.onPressed,
  });

  final String label;
  final _OptionState state;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    final (
      Color background,
      Color foreground,
      IconData? icon,
    ) = switch (state) {
      _OptionState.correct => (
        scheme.primaryContainer,
        scheme.onPrimaryContainer,
        Icons.check_circle,
      ),
      _OptionState.wrong => (
        scheme.errorContainer,
        scheme.onErrorContainer,
        Icons.cancel,
      ),
      _OptionState.dimmed => (
        scheme.surfaceContainerHighest,
        scheme.onSurfaceVariant,
        null,
      ),
      _OptionState.idle => (
        scheme.surfaceContainerHighest,
        scheme.onSurface,
        null,
      ),
    };

    return Semantics(
      button: true,
      label: label,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          padding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (icon != null) ...<Widget>[
              Icon(icon, size: 18),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                label,

                /// Dos líneas para que al 200% no se pierda el nombre, el botón gana altura con el texto del sistema
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _RankingSection extends StatelessWidget {
  const _RankingSection({required this.ranking});

  final List<TriviaResult> ranking;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(
                  Icons.leaderboard_outlined,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  AppStrings.triviaRanking,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (ranking.isEmpty)
              Text(
                AppStrings.triviaRankingEmpty,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              )
            else
              for (int i = 0; i < ranking.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: <Widget>[
                      SizedBox(
                        width: 24,
                        child: Text(
                          '${i + 1}.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          '${ranking[i].score} ${AppStrings.triviaScore.toLowerCase()}'
                          ' · ${ranking[i].correctAnswers}/${ranking[i].totalQuestions}'
                          ' · ${ranking[i].accuracyPercent}%',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

class _AchievementsSection extends StatelessWidget {
  const _AchievementsSection({required this.unlocked, required this.language});

  final List<TriviaAchievement> unlocked;
  final String language;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Set<String> codes = unlocked
        .map((TriviaAchievement a) => a.code)
        .toSet();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(
                  Icons.emoji_events_outlined,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  AppStrings.triviaAchievements,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (unlocked.isEmpty)
              Text(
                AppStrings.triviaAchievementsEmpty,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              )
            else
              for (final TriviaAchievement achievement
                  in TriviaAchievements.all) ...<Widget>[
                Row(
                  children: <Widget>[
                    Icon(
                      codes.contains(achievement.code)
                          ? Icons.emoji_events
                          : Icons.lock_outline,
                      size: 16,
                      color: codes.contains(achievement.code)
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            achievement.titleFor(language),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            achievement.descriptionFor(language),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
          ],
        ),
      ),
    );
  }
}

/// Factor de escala del texto del sistema, acotado a [1, 2]
double _textScale(BuildContext context) =>
    MediaQuery.textScalerOf(context).scale(1).clamp(1, 2);