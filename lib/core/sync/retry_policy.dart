import 'dart:math' as math;

import '../errors/failure.dart';

/// Política de reintentos
/// 3 intentos, 2 s de espera inicial, duplicando y con techo de 30 s.
class RetryPolicy {
  const RetryPolicy({
    this.maxAttempts = 3,
    this.initialDelay = const Duration(seconds: 2),
    this.maxDelay = const Duration(seconds: 30),
  }) : assert(maxAttempts > 0);

  final int maxAttempts;
  final Duration initialDelay;
  final Duration maxDelay;

  Duration delayFor(int attempt) {
    final double factor = math.pow(2, math.max(0, attempt - 1)).toDouble();
    final Duration candidate = Duration(
      milliseconds: (initialDelay.inMilliseconds * factor).round(),
    );
    return candidate > maxDelay ? maxDelay : candidate;
  }

  /// Ejecuta [action] reintentando únicamente fallos reintentables.
  /// [onRetry] permite al coordinador publicar el estado
  /// `EsperandoReintento` en el indicador.
  Future<T> run<T>(
    Future<T> Function() action, {
    void Function(int attempt, Duration delay, AppFailure failure)? onRetry,
  }) async {
    AppFailure? lastFailure;
    for (int attempt = 1; attempt <= maxAttempts; attempt++) {
      try {
        return await action();
      } on AppFailure catch (failure) {
        lastFailure = failure;
        if (!failure.isRetryable || attempt == maxAttempts) rethrow;
        final Duration delay = delayFor(attempt);
        onRetry?.call(attempt, delay, failure);
        await Future<void>.delayed(delay);
      }
    }
    throw lastFailure ?? const AppFailure(FailureType.unknown);
  }
}
