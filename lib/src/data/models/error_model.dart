import 'package:net_service/net_service.dart';

class ErrorModel extends BaseModel {
  final String message;
  final int status;
  final Map data;

  ErrorModel({required this.message, required this.status, required this.data});

  @override
  Map<String, dynamic> toJSON() => {
    'message': message,
    'status': status,
    'data': data,
  };

  ErrorModel.fromJSON(Map<String, dynamic> json)
    : this(
        message: json['message'],
        status: json['status'],
        data: json['data'],
      );
}
