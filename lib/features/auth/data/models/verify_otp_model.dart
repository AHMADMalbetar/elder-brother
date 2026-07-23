import 'dart:convert';

VerifyOtpModel verifyOtpModelFromJson(dynamic str) =>
    VerifyOtpModel.fromJson(str is String ? json.decode(str) : str);

String verifyOtpModelToJson(VerifyOtpModel data) => json.encode(data.toJson());

class VerifyOtpModel {
  VerifyOtpModel({this.token, this.message});

  final String? token;
  final String? message;

  factory VerifyOtpModel.fromJson(Map<String, dynamic> json) {
    return VerifyOtpModel(
      token: json['token']?.toString(),
      message: json['message']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'token': token,
        'message': message,
      };
}
