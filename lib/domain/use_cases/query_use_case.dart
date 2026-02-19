import 'package:application/data/storage/storage.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:net_service/net_service.dart';

class QueryUseCase extends BaseUseCase {
  final Storage _storage = Storage();
  final Connectivity _connectivity = Connectivity();

  QueryUseCase({required super.dio});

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

  @override
  Future<void> getNotesList({
    required Function(List<NoteModel>) onResponse,
    required Function(String) onError,
  }) async {
    if (lastAuth != null) {
      return await super.getNotesList(onResponse: onResponse, onError: onError);
    } else {
      return await onResponse(_storage.notesList);
    }
  }
}
