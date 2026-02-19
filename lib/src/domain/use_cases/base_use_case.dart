import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:net_service/net_service.dart';

class BaseUseCase {
  final Client _client;

  BaseUseCase({required Dio dio}) : _client = Client(dio: dio);

  AuthModel? get lastAuth => _client.lastAuth;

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

  Future<void> login({
    required Function(AuthModel) onResponse,
    required Function(String) onError,
    required String identity,
    required String password,
  }) async {
    await request(
      request: () => _client.login(identity: identity, password: password),
      onResponse: onResponse,
      onError: onError,
    );
  }

  Future<void> createNote({
    required Function(NoteModel) onResponse,
    required Function(String) onError,
    required String user,
    required String name,
    required String text,
  }) async {
    await request(
      request: () => _client.createNote(user: user, name: name, text: text),
      onResponse: onResponse,
      onError: onError,
    );
  }

  Future<void> getNotesList({
    required Function(List<NoteModel>) onResponse,
    required Function(String) onError,
  }) async {
    await request(
      request: () => _client.getNotesList(),
      onResponse: onResponse,
      onError: onError,
    );
  }

  Future<void> updateNote({
    required Function(NoteModel) onResponse,
    required Function(String) onError,
    required String id,
    required String user,
    required String name,
    required String text,
  }) async {
    await request(
      request: () =>
          _client.updateNote(id: id, user: user, name: name, text: text),
      onResponse: onResponse,
      onError: onError,
    );
  }

  Future<void> deleteNote({
    required Function(void) onResponse,
    required Function(String) onError,
    required String id,
  }) async {
    await request(
      request: () => _client.deleteNote(id: id),
      onResponse: onResponse,
      onError: onError,
    );
  }

  Future<void> getNote({
    required Function(void) onResponse,
    required Function(String) onError,
    required String id,
  }) async {
    await request(
      request: () => _client.getNote(id: id),
      onResponse: onResponse,
      onError: onError,
    );
  }

  Future<void> createMedia({
    required Function(MediaModel) onResponse,
    required Function(String) onError,
    required String user,
    required MultipartFile file,
  }) async {
    await request(
      request: () => _client.createMedia(user: user, file: file),
      onResponse: onResponse,
      onError: onError,
    );
  }

  Future<void> getMedia({
    required Function(MediaModel) onResponse,
    required Function(String) onError,
    required String id,
  }) async {
    await request(
      request: () => _client.getMedia(id: id),
      onResponse: onResponse,
      onError: onError,
    );
  }

  Future<void> deleteMedia({
    required Function(void) onResponse,
    required Function(String) onError,
    required String id,
  }) async {
    await request(
      request: () => _client.deleteMedia(id: id),
      onResponse: onResponse,
      onError: onError,
    );
  }

  Future<void> getMediaList({
    required Function(List<MediaModel>) onResponse,
    required Function(String) onError,
  }) async {
    await request(
      request: () => _client.getMediaList(),
      onResponse: onResponse,
      onError: onError,
    );
  }

  Future<void> getMediaFile({
    required Function(Uint8List) onResponse,
    required Function(String) onError,
    required String id,
    required String file,
  }) async {
    await request(
      request: () => _client.getMediaFile(id: id, file: file),
      onResponse: onResponse,
      onError: onError,
    );
  }
}
