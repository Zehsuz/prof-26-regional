import 'package:net_service/net_service.dart';

class NoteModel extends BaseModel {
  final String id;
  final String user;
  final String name;
  final String text;
  final DateTime created;
  final DateTime updated;

  NoteModel({
    required this.id,
    required this.user,
    required this.name,
    required this.text,
    required this.created,
    required this.updated,
  });

  @override
  Map<String, dynamic> toJSON() => {
    'id': id,
    'user': user,
    'name': name,
    'text': text,
    'created': created.toIso8601String(),
    'updated': updated.toIso8601String(),
  };

  static List<NoteModel> fromJSONList(List list) =>
      list.map((e) => NoteModel.fromJSON(e)).toList();

  NoteModel.fromJSON(Map<String, dynamic> json)
    : this(
        id: json['id'],
        user: json['user'],
        name: json['name'],
        text: json['text'],
        created: DateTime.parse(json['created']),
        updated: DateTime.parse(json['updated']),
      );
}
