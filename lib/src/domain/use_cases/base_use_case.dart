import 'package:dio/dio.dart';

import '../../../ai_service.dart';

class BaseUseCase {
  final Client _client;
  final String apiKey;

  BaseUseCase({required Dio dio, required this.apiKey})
    : _client = Client(dio: dio);

  Future<void> request<T>({
    required Future<T> Function() request,
    required Function(T) onResponse,
    required Function(String) onError,
  }) async {
    try {
      T response = await request();
      await onResponse(response);
    } on Exception catch (e) {
      onError(castError(e));
    }
  }

  String castError(Exception e) {
    if (e is! DioException) {
      return e.toString();
    }
    if (e.response == null) {
      return e.toString();
    }
    return '${e.response!.statusMessage} (${e.response!.statusCode})\n${e.message}';
  }

  Future<void> aiRequest({
    required Function(String) onResponse,
    required Function(String) onError,
    required String message,
    required String model,
  }) async {
    await request(
      request: () =>
          _client.aiRequest(model: model, message: message, apiKey: apiKey),
      onResponse: onResponse,
      onError: onError,
    );
  }
}
