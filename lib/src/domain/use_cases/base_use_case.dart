import 'package:dio/dio.dart';
import 'package:net_service/net_service.dart';

class BaseUseCase {
  final Client _client;

  BaseUseCase({required Dio dio}) : _client = Client(dio: dio);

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
    try {
      final errorModel = ErrorModel.fromJSON(e.response!.data);
      return '${errorModel.message} (${errorModel.status})\n${errorModel.data}';
    } on Exception {
      return '${e.response!.statusMessage} (${e.response!.statusCode})\n${e.message}';
    }
  }

  Future<void> signup({
    required Function(UserModel) onResponse,
    required Function(String) onError,
    required String email,
    required String password,
    required String passwordConfirm,
  }) async {
    await request(
      request: () => _client.signup(
        email: email,
        password: password,
        passwordConfirm: passwordConfirm,
      ),
      onResponse: onResponse,
      onError: onError,
    );
  }
}
