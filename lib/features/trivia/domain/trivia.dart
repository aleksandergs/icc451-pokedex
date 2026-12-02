/// Entidades de la trivia. No dependen de Flutter ni de la base de datos
library;

/// Una opción de respuesta: el nombre de un Pokémon
class TriviaOption {
  const TriviaOption({required this.pokemonId, required this.label});

  final int pokemonId;
  final String label;
}

/// Una pregunta: la silueta de un Pokémon y cuatro nombres
class TriviaQuestion {
  const TriviaQuestion({
    required this.pokemonId,
    required this.correctLabel,
    required this.options,
  });

  /// Pokémon cuya silueta se muestra
  final int pokemonId;
  final String correctLabel;
  final List<TriviaOption> options;

  bool isCorrect(int? answerId) => answerId == pokemonId;
}

/// Respuesta registrada de una partida
class TriviaAnswerRecord {
  const TriviaAnswerRecord({
    required this.pokemonId,
    required this.correct,
    required this.answeredAt,
  });

  final int? pokemonId;
  final bool correct;
  final DateTime answeredAt;
}

/// Resultado de una partida terminada
class TriviaResult {
  const TriviaResult({
    required this.score,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.duration,
    required this.bestStreak,
    required this.playedAt,
    this.answers = const <TriviaAnswerRecord>[],
  });

  final int score;
  final int correctAnswers;
  final int totalQuestions;
  final Duration duration;
  final int bestStreak;
  final DateTime playedAt;
  final List<TriviaAnswerRecord> answers;

  /// Aciertos sobre el total, 0 si no hubo preguntas
  double get accuracy =>
      totalQuestions == 0 ? 0 : correctAnswers / totalQuestions;

  int get accuracyPercent => (accuracy * 100).round();
}

/// Logro con su umbral documentado
class TriviaAchievement {
  const TriviaAchievement({
    required this.code,
    required this.title,
    required this.titleEn,
    required this.description,
    required this.descriptionEn,
  });

  final String code;
  final String title;
  final String titleEn;
  final String description;
  final String descriptionEn;

  /// Título en el idioma activo de la interfaz
  String titleFor(String languageCode) =>
      languageCode == 'en' ? titleEn : title;

  /// Descripción en el idioma activo de la interfaz
  String descriptionFor(String languageCode) =>
      languageCode == 'en' ? descriptionEn : description;
}

/// Catálogo de logros y sus umbrales
class TriviaAchievements {
  const TriviaAchievements._();

  static const String firstGameCode = 'first_game';
  static const String score100Code = 'score_100';
  static const String perfectCode = 'perfect';
  static const String fiveGamesCode = 'five_games';
  static const String streak10Code = 'streak_10';

  /// Puntuación mínima del logro `score_100`
  static const int scoreThreshold = 100;

  /// Partidas necesarias para `five_games`
  static const int gamesThreshold = 5;

  /// Racha de aciertos para `streak_10`
  static const int streakThreshold = 10;

  static const TriviaAchievement firstGame = TriviaAchievement(
    code: firstGameCode,
    title: 'Primer paso',
    titleEn: 'First step',
    description: 'Completa tu primera partida de trivia.',
    descriptionEn: 'Complete your first trivia game.',
  );

  static const TriviaAchievement score100 = TriviaAchievement(
    code: score100Code,
    title: 'Cien puntos',
    titleEn: 'One hundred points',
    description: 'Consigue $scoreThreshold puntos en una partida.',
    descriptionEn: 'Score $scoreThreshold points in a single game.',
  );

  static const TriviaAchievement perfect = TriviaAchievement(
    code: perfectCode,
    title: 'Sin fallos',
    titleEn: 'Flawless',
    description: 'Acierta todas las preguntas de una partida.',
    descriptionEn: 'Answer every question of a game correctly.',
  );

  static const TriviaAchievement fiveGames = TriviaAchievement(
    code: fiveGamesCode,
    title: 'Constancia',
    titleEn: 'Regular player',
    description: 'Juega $gamesThreshold partidas.',
    descriptionEn: 'Play $gamesThreshold games.',
  );

  static const TriviaAchievement streak10 = TriviaAchievement(
    code: streak10Code,
    title: 'En racha',
    titleEn: 'On a roll',
    description: 'Acierta $streakThreshold preguntas seguidas.',
    descriptionEn: 'Answer $streakThreshold questions in a row.',
  );

  static const List<TriviaAchievement> all = <TriviaAchievement>[
    firstGame,
    score100,
    perfect,
    fiveGames,
    streak10,
  ];

  static TriviaAchievement? byCode(String code) {
    for (final TriviaAchievement achievement in all) {
      if (achievement.code == code) return achievement;
    }
    return null;
  }

  /// Logros que cumple una partida recién terminada
  /// [gamesPlayed] incluye la partida actual, porque se evalua después de guardarla.
  static List<String> evaluate({
    required int score,
    required int correctAnswers,
    required int totalQuestions,
    required int bestStreak,
    required int gamesPlayed,
  }) {
    return <String>[
      if (gamesPlayed >= 1) firstGameCode,
      if (score >= scoreThreshold) score100Code,
      if (totalQuestions > 0 && correctAnswers == totalQuestions) perfectCode,
      if (gamesPlayed >= gamesThreshold) fiveGamesCode,
      if (bestStreak >= streakThreshold) streak10Code,
    ];
  }
}
