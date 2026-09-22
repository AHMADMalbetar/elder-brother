import 'dart:convert';

LogoutModel logoutModelFromJson(dynamic str) =>
    LogoutModel.fromJson(str is String ? json.decode(str) : str);

String logoutModelToJson(LogoutModel data) => json.encode(data.toJson());

class LogoutModel {
  LogoutModel({this.message});

  final String? message;

  factory LogoutModel.fromJson(Map<String, dynamic> json) {
    return LogoutModel(message: json['message']?.toString());
  }

  Map<String, dynamic> toJson() => {'message': message};
}
