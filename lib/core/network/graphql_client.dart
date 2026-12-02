import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:icc451_pokedex/core/network/pokeapi_queries.dart';

import '../errors/failure.dart';

/// Cliente GraphQL HTTP de lectura
class GraphQlClient {
  static const int defaultTimeout = 15;

  GraphQlClient({
    required this.endpoint,
    http.Client? httpClient,
    this.timeout = const Duration(seconds: defaultTimeout),
    bool Function()? simulateOutage,
  }) : _http = httpClient ?? http.Client(),
       _simulateOutage = simulateOutage ?? (() => false);

  final Uri endpoint;
  final Duration timeout;
  final http.Client _http;
  final bool Function() _simulateOutage;
  int _requestCounter = 0;
  int get requestCount => _requestCounter;

  /// ejecuta una consulta y devuelve el objeto `data` de la respuesta.
  /// [timeout] permite adelantar el corte en consultas baratas como el sondeo de
  /// salud, que no deben esperar los 15 s de una consulta de datos.
  Future<Map<String, dynamic>> query(
    String document, {
    Map<String, dynamic>? variables,
    Duration? timeout,
  }) async {
    if (_simulateOutage()) {
      throw const AppFailure(
        FailureType.serverError,
        message: 'Fallo simulado desde Ajustes (PA-08)',
      );
    }

    _requestCounter++;
    final String body = jsonEncode(<String, dynamic>{
      'query': document,
      if (variables != null && variables.isNotEmpty) 'variables': variables,
    });

    http.Response response;
    try {
      response = await _http
          .post(
            endpoint,
            headers: const <String, String>{
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: body,
          )
          .timeout(timeout ?? this.timeout);
    } on TimeoutException {
      throw const AppFailure(FailureType.timeout);
    } on SocketException catch (error) {
      throw AppFailure(FailureType.noConnection, message: error.message);
    } on http.ClientException catch (error) {
      throw AppFailure(FailureType.noConnection, message: error.message);
    } on Object catch (error) {
      /// En Android un fallo de TLS (`HandshakeException`) o de resolución no es
      /// `SocketException`: se traduce aquí para que nunca escape una excepción
      /// cruda hacia el dominio ni hacia la interfaz
      throw AppFailure(FailureType.noConnection, message: '$error');
    }

    if (response.statusCode == 429) {
      throw const AppFailure(
        FailureType.rateLimited,
        message: 'HTTP 429',
      );
    }
    if (response.statusCode >= 400) {
      throw AppFailure(
        FailureType.serverError,
        message: 'HTTP ${response.statusCode}',
      );
    }

    late final Map<String, dynamic> decoded;
    try {
      decoded =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    } on Object catch (error) {
      /// `jsonDecode` lanza `FormatException`, pero el cast puede lanzar
      /// `TypeError` si el cuerpo no es un objeto JSON
      throw AppFailure(FailureType.responseError, message: '$error');
    }

    final dynamic errors = decoded['errors'];
    final dynamic data = decoded['data'];

    if (errors is List && errors.isNotEmpty) {
      final String detail = errors
          .map(
            (dynamic error) => error is Map ? '${error['message']}' : '$error',
          )
          .join(' | ');
      final bool partial = data is Map && data.isNotEmpty;

      throw AppFailure(
        FailureType.graphql,
        message: partial ? 'Respuesta parcial: $detail' : detail,
      );
    }

    if (data is! Map<String, dynamic>) {
      throw const AppFailure(FailureType.responseError);
    }
    return data;
  }

  Future<bool> ping() async {
    try {
      await query(kHealthQuery, variables: const {});
      return true;
    } on AppFailure {
      return false;
    }
  }

  void dispose() => _http.close();
}
