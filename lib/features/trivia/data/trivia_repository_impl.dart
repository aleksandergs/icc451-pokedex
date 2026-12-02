import 'dart:math';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../../core/database/database.dart';
import '../domain/trivia.dart';
import '../domain/trivia_repository.dart';

/// Implementación local: lee el catálogo de SQLite y guarda las partidas y los
/// logros en las mismas transacciones
class TriviaRepositoryImpl implements TriviaRepository {
  TriviaRepositoryImpl({required AppDatabase database, Random? random})
    : _db = database,
      _random = random ?? Random();

  final AppDatabase _db;
  final Random _random;

  /// Pokémon con al menos un nombre legible
  static const String _poolQuery =
      'SELECT id, name, display_name_es, display_name_en FROM pokemon';

  @override
  Future<int> availableCount() async {
    final QueryRow row = await _db
        .customSelect('SELECT COUNT(*) AS c FROM pokemon')
        .getSingle();
    return row.read<int>('c');
  }

  @override
  Future<List<TriviaQuestion>> buildGame({
    int questions = TriviaRepository.questionsPerGame,
    int options = TriviaRepository.optionsPerQuestion,
    String languageCode = 'es',
  }) async {
    final List<QueryRow> rows = await _db.customSelect(_poolQuery).get();
    if (rows.length < TriviaRepository.minimumPokemon ||
        rows.length <= options) {
      return const <TriviaQuestion>[];
    }

    final List<({int id, String label})> pool =
        <({int id, String label})>[
              for (final QueryRow row in rows)
                (id: row.read<int>('id'), label: _label(row, languageCode)),
            ]
            .where((({int id, String label}) entry) => entry.label.isNotEmpty)
            .toList();

    /// Se mezcla una vez: la partida y el orden de las opciones salen de aquí
    pool.shuffle(_random);

    /// La pregunta usa un Pokémon distinto cada vez, sin repetir silueta
    final int total = min(questions, pool.length);
    final List<TriviaQuestion> game = <TriviaQuestion>[];

    for (int i = 0; i < total; i++) {
      final ({int id, String label}) target = pool[i];

      /// Se descartan nombres repetidos: dos opciones iguales harían la pregunta ambigua
      final Set<String> usedLabels = <String>{target.label.toLowerCase()};
      final List<TriviaOption> wrong = <TriviaOption>[];
      for (final ({int id, String label}) candidate in pool) {
        if (candidate.id == target.id) continue;
        if (!usedLabels.add(candidate.label.toLowerCase())) continue;
        wrong.add(
          TriviaOption(pokemonId: candidate.id, label: candidate.label),
        );
        if (wrong.length == options - 1) break;
      }
      if (wrong.length < options - 1) continue;

      final List<TriviaOption> choices = <TriviaOption>[
        TriviaOption(pokemonId: target.id, label: target.label),
        ...wrong,
      ]..shuffle(_random);

      game.add(
        TriviaQuestion(
          pokemonId: target.id,
          correctLabel: target.label,
          options: choices,
        ),
      );
    }

    return game;
  }

  @override
  Future<List<TriviaAchievement>> saveResult({
    required int score,
    required int correctAnswers,
    required int totalQuestions,
    required Duration duration,
    required int bestStreak,
    required List<TriviaAnswerRecord> answers,
  }) async {
    final DateTime now = DateTime.now();

    return _db.writeTransaction<List<TriviaAchievement>>(() async {
      final Set<String> before = await _unlockedCodes();

      final int resultId = await _db
          .into(_db.triviaResult)
          .insert(
            TriviaResultCompanion.insert(
              score: score,
              correctAnswers: correctAnswers,
              totalQuestions: totalQuestions,
              durationMs: Value<int>(duration.inMilliseconds),
              bestStreak: Value<int>(bestStreak),
              playedAt: now.millisecondsSinceEpoch,
            ),
          );

      if (answers.isNotEmpty) {
        await _db.batch((Batch batch) {
          for (final TriviaAnswerRecord answer in answers) {
            batch.insert(
              _db.triviaAnswer,
              TriviaAnswerCompanion.insert(
                resultId: resultId,
                pokemonId: Value<int?>(answer.pokemonId),
                correct: answer.correct,
                answeredAt: answer.answeredAt.millisecondsSinceEpoch,
              ),
            );
          }
        });
      }

      /// El conteo incluye la partida que se acaba de insertar
      final int gamesPlayed = await _gamesPlayed();
      final List<String> earned = TriviaAchievements.evaluate(
        score: score,
        correctAnswers: correctAnswers,
        totalQuestions: totalQuestions,
        bestStreak: bestStreak,
        gamesPlayed: gamesPlayed,
      );

      final List<TriviaAchievement> unlocked = <TriviaAchievement>[];
      for (final String code in earned) {
        if (before.contains(code)) continue;
        await _db
            .into(_db.achievement)
            .insert(
              AchievementData(
                code: code,
                unlockedAt: now.millisecondsSinceEpoch,
              ),
              mode: InsertMode.insertOrIgnore,
            );
        final TriviaAchievement? achievement = TriviaAchievements.byCode(code);
        if (achievement != null) unlocked.add(achievement);
      }

      debugPrint(
        '[Pokedex][trivia] partida guardada: $score puntos, '
        '${unlocked.length} logros nuevos',
      );
      return unlocked;
    });
  }

  @override
  Stream<List<TriviaResult>> watchRanking({int limit = 5}) async* {
    yield await _ranking(limit);
    await for (final int _ in _db.changes) {
      yield await _ranking(limit);
    }
  }

  @override
  Stream<List<TriviaAchievement>> watchAchievements() async* {
    yield await _achievements();
    await for (final int _ in _db.changes) {
      yield await _achievements();
    }
  }

  Future<List<TriviaResult>> _ranking(int limit) async {
    final List<TriviaResultData> rows =
        await (_db.select(_db.triviaResult)
              ..orderBy(<OrderClauseGenerator<$TriviaResultTable>>[
                ($TriviaResultTable t) =>
                    OrderingTerm(expression: t.score, mode: OrderingMode.desc),
                ($TriviaResultTable t) => OrderingTerm(
                  expression: t.playedAt,
                  mode: OrderingMode.desc,
                ),
              ])
              ..limit(limit))
            .get();

    return <TriviaResult>[
      for (final TriviaResultData row in rows)
        TriviaResult(
          score: row.score,
          correctAnswers: row.correctAnswers,
          totalQuestions: row.totalQuestions,
          duration: Duration(milliseconds: row.durationMs),
          bestStreak: row.bestStreak,
          playedAt: DateTime.fromMillisecondsSinceEpoch(row.playedAt),
        ),
    ];
  }

  Future<List<TriviaAchievement>> _achievements() async {
    final Set<String> unlocked = await _unlockedCodes();

    /// Se recorre el catálogo, no la tabla: así el orden es estable y se
    /// pueden mostrar también los que faltan
    return <TriviaAchievement>[
      for (final TriviaAchievement achievement in TriviaAchievements.all)
        if (unlocked.contains(achievement.code)) achievement,
    ];
  }

  Future<Set<String>> _unlockedCodes() async {
    final List<AchievementData> rows = await _db.select(_db.achievement).get();
    return rows.map((AchievementData row) => row.code).toSet();
  }

  Future<int> _gamesPlayed() async {
    final QueryRow row = await _db
        .customSelect('SELECT COUNT(*) AS c FROM trivia_result')
        .getSingle();
    return row.read<int>('c');
  }

  String _label(QueryRow row, String languageCode) {
    final String es = row.readNullable<String>('display_name_es') ?? '';
    final String en = row.readNullable<String>('display_name_en') ?? '';
    final String preferred = languageCode == 'en' ? en : es;
    if (preferred.isNotEmpty) return preferred;
    final String fallback = languageCode == 'en' ? es : en;
    if (fallback.isNotEmpty) return fallback;
    return row.read<String>('name');
  }
}
