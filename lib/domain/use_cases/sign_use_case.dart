import 'package:application/domain/use_cases/query_use_case.dart';
import 'package:net_service/net_service.dart';

class SignUpUseCase {
  final QueryUseCase _queryUseCase;

  SignUpUseCase({required QueryUseCase queryUseCase})
    : _queryUseCase = queryUseCase;

  Future<void> signup({
    required Function(AuthModel) onResponse,
    required Function(String) onError,
    required String email,
    required String password,
    required String passwordConfirm,
  }) async {
    await _queryUseCase.signup(
      onResponse: (_) async => await _queryUseCase.login(
        onResponse: onResponse,
        onError: onError,
        identity: email,
        password: password,
      ),
      onError: onError,
      email: email,
      password: password,
      passwordConfirm: passwordConfirm,
    );
  }
}
