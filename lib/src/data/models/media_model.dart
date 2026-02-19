import 'package:dio/dio.dart';
import 'package:net_service/net_service.dart';

class MediaModel extends BaseModel {
  final String id;
  final String user;
  final String file;
  final DateTime created;

  MediaModel({
    required this.id,
    required this.user,
    required this.file,
    required this.created,
  });

  @override
  Map<String, dynamic> toJSON() => {
    'id': id,
    'user': user,
    'file': file,
    'created': created.toIso8601String(),
  };

  static List<MediaModel> fromJSONList(List list) =>
      list.map((e) => MediaModel.fromJSON(e)).toList();

  MediaModel.fromJSON(Map<String, dynamic> json)
    : this(
        id: json['id'],
        user: json['user'],
        file: json['file'],
        created: DateTime.parse(json['created']),
      );
}
