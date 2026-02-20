import 'package:ai_service/ai_service.dart';
import 'package:dio/dio.dart';

class Client implements Repository {
  final Dio _dio;

  Client({required Dio dio}) : _dio = dio;

  @override
  Future<String> aiRequest({
    required String model,
    required String message,
    required String apiKey,
  }) async {
    Response response = await _dio.post(
      '/v1/chat/completions',
      options: Options(headers: {"Authorization": "Bearer $apiKey"}),
      data: {
        "model": model,
        "messages": [
          {"role": "user", "content": message},
        ],
      },
    );
    return response.data['choices'][0]['message']['content'];
  }
}
