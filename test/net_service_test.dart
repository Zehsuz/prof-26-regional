import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:net_service/net_service.dart';

BaseUseCase _useCase = BaseUseCase(
  dio: Dio(.new(baseUrl: 'http://188.127.227.228:8080/api')),
);

final testString = DateTime.now().microsecondsSinceEpoch.toString();
final email = '$testString@gmail.com';
final password = r'Pa$$w0rd';

void onResponse<T>(dynamic obj) {
  stdout.writeln(obj.toString());
  expect(obj, isInstanceOf<T>());
}

void onError(String e) => fail(e);

void main() {
  late NoteModel noteModel;
  late MediaModel mediaModel;
  group('NetService', () {
    test('signUp', () async {
      await _useCase.signup(
        onResponse: onResponse<UserModel>,
        onError: onError,
        email: email,
        password: password,
        passwordConfirm: password,
      );
    });
    test('login', () async {
      await _useCase.login(
        onResponse: onResponse<AuthModel>,
        onError: onError,
        identity: email,
        password: password,
      );
    });
    test('createNote', () async {
      await _useCase.createNote(
        onResponse: (obj) {
          onResponse<NoteModel>(obj);
          noteModel = obj;
        },
        onError: onError,
        user: _useCase.lastAuth!.record.id,
        name: 'name',
        text: 'text',
      );
    });
    test('getNotesList', () async {
      await _useCase.getNotesList(
        onResponse: onResponse<List<NoteModel>>,
        onError: onError,
      );
    });
    test('updateNote', () async {
      await _useCase.updateNote(
        onResponse: onResponse<NoteModel>,
        onError: onError,
        user: _useCase.lastAuth!.record.id,
        id: noteModel.id,
        name: 'update name',
        text: 'update text',
      );
    });
    test('getNote', () async {
      await _useCase.getNote(
        onResponse: onResponse<NoteModel>,
        onError: onError,
        id: noteModel.id,
      );
    });
    test('deleteNote', () async {
      await _useCase.deleteNote(
        onResponse: (obj) async {
          await _useCase.getNote(
            onResponse: (e) => onError,
            onError: onResponse<String>,
            id: noteModel.id,
          );
        },
        onError: onError,
        id: noteModel.id,
      );
    });
    test('createMedia', () async {
      await _useCase.createMedia(
        onResponse: (obj) {
          onResponse<MediaModel>(obj);
          mediaModel = obj;
        },
        onError: onError,
        user: _useCase.lastAuth!.record.id,
        file: .fromString(testString, filename: '$testString.txt'),
      );
    });
    test('getMedia', () async {
      await _useCase.getMedia(
        onResponse: onResponse<MediaModel>,
        onError: onError,
        id: mediaModel.id,
      );
    });
    test('getMediaList', () async {
      await _useCase.getMediaList(
        onResponse: onResponse<List<MediaModel>>,
        onError: onError,
      );
    });
    test('getMediaFile', () async {
      await _useCase.getMediaFile(
        onResponse: onResponse<Uint8List>,
        onError: onError,
        id: mediaModel.id,
        file: mediaModel.file,
      );
    });
    test('deleteMedia', () async {
      await _useCase.deleteMedia(
        onResponse: (obj) async {
          await _useCase.getMedia(
            onResponse: (e) => onError,
            onError: onResponse<String>,
            id: mediaModel.id,
          );
        },
        onError: onError,
        id: mediaModel.id,
      );
    });
  });
}
