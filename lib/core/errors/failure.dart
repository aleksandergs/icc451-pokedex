enum FailureType {
  noConnection,
  timeout,
  serverError,
  responseError,
  rateLimited,
  local,
  graphql,
  unknown,
}

class AppFailure implements Exception {
  const AppFailure(this.type, {this.message});

  final FailureType type;
  final String? message;

  bool get isRetryable => type != FailureType.graphql;

  bool get isConnectionIssue =>
      type == FailureType.noConnection ||
      type == FailureType.timeout ||
      type == FailureType.serverError;

  @override
  String toString() => message ?? type.name;
}
