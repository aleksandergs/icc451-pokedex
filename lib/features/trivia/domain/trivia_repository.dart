import 'trivia.dart';

/// Acceso a las partidas, el ranking y los logros de la trivia
abstract class TriviaRepository {
  /// Mínimo de Pokémon locales para que una partida tenga sentido
  static const int minimumPokemon = 12;

  /// Preguntas por partida
  static const int questionsPerGame = 10;

  /// Opciones por pregunta
  static const int optionsPerQuestion = 4;

  /// Segundos por pregunta
  static const int secondsPerQuestion = 15;

  /// Puntos base por acierto, más un punto por segundo restante
  static const int basePoints = 10;

  /// Cuántos Pokémon hay descargados: decide si se puede jugar
  Future<int> availableCount();

  /// Genera una partida nueva con las preguntas ya mezcladas
  Future<List<TriviaQuestion>> buildGame({
    int questions = questionsPerGame,
    int options = optionsPerQuestion,
    String languageCode = 'es',
  });

  /// Guarda la partida y devuelve **solo** los logros desbloqueados ahora
  Future<List<TriviaAchievement>> saveResult({
    required int score,
    required int correctAnswers,
    required int totalQuestions,
    required Duration duration,
    required int bestStreak,
    required List<TriviaAnswerRecord> answers,
  });

  /// Mejores partidas, de mayor a menor puntuación
  Stream<List<TriviaResult>> watchRanking({int limit = 5});

  /// Logros desbloqueados, en el orden del catálogo
  Stream<List<TriviaAchievement>> watchAchievements();
}
