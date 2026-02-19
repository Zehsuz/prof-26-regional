import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:net_service/net_service.dart';

abstract interface class Repository {
  AuthModel? get lastAuth;

  Future<UserModel> signup({
    required String email,
    required String password,
    required String passwordConfirm,
  });

  Future<AuthModel> login({required String identity, required String password});

  Future<NoteModel> createNote({
    required String user,
    required String name,
    required String text,
  });

  Future<List<NoteModel>> getNotesList();

  Future<NoteModel> updateNote({
    required String user,
    required String name,
    required String text,
    required String id,
  });

  Future<void> deleteNote({required String id});

  Future<NoteModel> getNote({required String id});

  Future<MediaModel> createMedia({
    required String user,
    required MultipartFile file,
  });

  Future<MediaModel> getMedia({required String id});

  Future<void> deleteMedia({required String id});

  Future<List<MediaModel>> getMediaList();

  Future<Uint8List> getMediaFile({required String id, required String file});

}
