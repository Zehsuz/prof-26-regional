import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:net_service/net_service.dart';

class Client implements Repository {
  final Dio _dio;
  AuthModel? _lastAuth;

  Client({required Dio dio}) : _dio = dio;

  @override
  AuthModel? get lastAuth => _lastAuth;

  Options get _options => Options(
    headers: {if (_lastAuth != null) 'Authorization': _lastAuth!.token},
  );

  String get _collectionsEndpoint => '/collections';

  String get _collectionsUsersEndpoint => '$_collectionsEndpoint/users';

  String get _collectionsNotesEndpoint => '$_collectionsEndpoint/notes';

  String get _collectionsMediaEndpoint => '$_collectionsEndpoint/media';

  @override
  Future<UserModel> signup({
    required String email,
    required String password,
    required String passwordConfirm,
  }) async {
    Response response = await _dio.post(
      '$_collectionsUsersEndpoint/records',
      options: _options,
      data: {
        "email": email,
        "password": password,
        "passwordConfirm": passwordConfirm,
        "emailVisibility": true,
      },
    );
    return .fromJSON(response.data);
  }

  @override
  Future<AuthModel> login({
    required String identity,
    required String password,
  }) async {
    Response response = await _dio.post(
      '$_collectionsUsersEndpoint/auth-with-password',
      options: _options,
      data: {"identity": identity, "password": password},
    );
    _lastAuth = .fromJSON(response.data);
    return _lastAuth!;
  }

  @override
  Future<NoteModel> createNote({
    required String user,
    required String name,
    required String text,
  }) async {
    Response response = await _dio.post(
      '$_collectionsNotesEndpoint/records',
      options: _options,
      data: {'user': user, 'name': name, 'text': text},
    );
    return .fromJSON(response.data);
  }

  @override
  Future<List<NoteModel>> getNotesList() async {
    Response response = await _dio.get(
      '$_collectionsNotesEndpoint/records',
      options: _options,
    );
    return NoteModel.fromJSONList(response.data['items']);
  }

  @override
  Future<NoteModel> updateNote({
    required String user,
    required String id,
    required String name,
    required String text,
  }) async {
    Response response = await _dio.patch(
      '$_collectionsNotesEndpoint/records/$id',
      options: _options,
      data: {'user': user, 'name': name, 'text': text},
    );
    return .fromJSON(response.data);
  }

  @override
  Future<void> deleteNote({required String id}) async {
    await _dio.delete(
      '$_collectionsNotesEndpoint/records/$id',
      options: _options,
    );
  }

  @override
  Future<NoteModel> getNote({required String id}) async {
    Response response = await _dio.get(
      '$_collectionsNotesEndpoint/records/$id',
      options: _options,
    );
    return .fromJSON(response.data);
  }

  @override
  Future<MediaModel> createMedia({
    required String user,
    required MultipartFile file,
  }) async {
    Response response = await _dio.post(
      '$_collectionsMediaEndpoint/records',
      options: _options,
      data: FormData.fromMap({'user': user, 'file': file}),
    );
    return .fromJSON(response.data);
  }

  @override
  Future<MediaModel> getMedia({required String id}) async {
    Response response = await _dio.get(
      '$_collectionsMediaEndpoint/records/$id',
      options: _options,
    );
    return .fromJSON(response.data);
  }

  @override
  Future<void> deleteMedia({required String id}) async {
    await _dio.delete(
      '$_collectionsMediaEndpoint/records/$id',
      options: _options,
    );
  }

  @override
  Future<List<MediaModel>> getMediaList() async {
    Response response = await _dio.get(
      '$_collectionsMediaEndpoint/records',
      options: _options,
    );
    return MediaModel.fromJSONList(response.data['items']);
  }

  @override
  Future<Uint8List> getMediaFile({
    required String id,
    required String file,
  }) async {
    Response response = await _dio.get(
      '/files/media/$id/$file',
      options: Options(responseType: .bytes),
    );
    return response.data;
  }
}
