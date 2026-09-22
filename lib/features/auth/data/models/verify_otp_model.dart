import 'dart:convert';

import 'user_model.dart';

VerifyOtpModel verifyOtpModelFromJson(dynamic str) =>
    VerifyOtpModel.fromJson(str is String ? json.decode(str) : str);

String verifyOtpModelToJson(VerifyOtpModel data) => json.encode(data.toJson());

class VerifyOtpModel {
  VerifyOtpModel({this.user, this.token, this.message, this.nextAction});

  final UserModel? user;
  final String? token;
  final String? message;
  final String? nextAction;

  factory VerifyOtpModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    final userJson = data['user'];
    return VerifyOtpModel(
      user: userJson is Map<String, dynamic>
          ? UserModel.fromJson(userJson)
          : null,
      token:
          data['access_token']?.toString() ??
          data['token']?.toString() ??
          json['access_token']?.toString() ??
          json['token']?.toString(),
      message: json['message']?.toString() ?? data['message']?.toString(),
      nextAction:
          data['nextAction']?.toString() ??
          data['next_action']?.toString() ??
          json['nextAction']?.toString() ??
          json['next_action']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'user': user?.toJson(),
    'token': token,
    'message': message,
    'nextAction': nextAction,
  };
}
