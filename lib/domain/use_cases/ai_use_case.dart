import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:ai_service/ai_service.dart';

class AiUseCase extends BaseUseCase {
  final Connectivity _connectivity = Connectivity();

  AiUseCase({required super.dio, required super.apiKey});

  @override
  Future<void> request<T>({
    required Future<T> Function() request,
    required Function(T) onResponse,
    required Function(String) onError,
  }) async {
    final result = await _connectivity.checkConnectivity();
    if (result.contains(ConnectivityResult.none)) {
      return await onError('Device not connected to any network!');
    } else {
      return await super.request(
        request: request,
        onResponse: onResponse,
        onError: onError,
      );
    }
  }
}
