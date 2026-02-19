import 'package:net_service/net_service.dart';

class AuthModel extends BaseModel {
  final String token;
  final UserModel record;

  AuthModel({required this.token, required this.record});

  @override
  Map<String, dynamic> toJSON() => {'token': token, 'record': record};

  AuthModel.fromJSON(Map<String, dynamic> json)
    : this(token: json['token'], record: .fromJSON(json['record']));
}
