import 'dart:convert';

LoginModel loginModelFromJson(dynamic str) =>
    LoginModel.fromJson(str is String ? json.decode(str) : str);

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  LoginModel({this.token, this.message});

  final String? token;
  final String? message;

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      token: json['token']?.toString(),
      message: json['message']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'token': token,
        'message': message,
      };
}
