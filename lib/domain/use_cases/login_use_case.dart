import 'package:application/domain/use_cases/query_use_case.dart';
import 'package:net_service/net_service.dart';

class LoginUseCase {
  final QueryUseCase _queryUseCase;

  LoginUseCase({required QueryUseCase queryUseCase})
    : _queryUseCase = queryUseCase;

  Future<void> login({
    required Function(AuthModel) onResponse,
    required Function(String) onError,
    required String email,
    required String password,
  }) async {
    await _queryUseCase.login(
      onResponse: onResponse,
      onError: onError,
      identity: email,
      password: password,
    );
  }
}
