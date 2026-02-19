import 'package:net_service/net_service.dart';

class UserModel extends BaseModel {
  final String id;
  final String email;
  final DateTime created;

  UserModel({required this.id, required this.email, required this.created});

  @override
  Map<String, dynamic> toJSON() => {
    'id': id,
    'email': email,
    'created': created.toIso8601String(),
  };

  UserModel.fromJSON(Map<String, dynamic> json)
    : this(
        id: json['id'],
        email: json['email'],
        created: DateTime.parse(json['created']),
      );
}
