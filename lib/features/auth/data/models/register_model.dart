import 'dart:convert';

RegisterModel registerModelFromJson(dynamic str) =>
    RegisterModel.fromJson(str is String ? json.decode(str) : str);

String registerModelToJson(RegisterModel data) => json.encode(data.toJson());

class RegisterModel {
  RegisterModel({this.token, this.message});

  final String? token;
  final String? message;

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      token: json['token']?.toString(),
      message: json['message']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'token': token,
        'message': message,
      };
}
