import 'dart:convert';

import 'user_model.dart';

RegisterModel registerModelFromJson(dynamic str) =>
    RegisterModel.fromJson(str is String ? json.decode(str) : str);

String registerModelToJson(RegisterModel data) => json.encode(data.toJson());

class RegisterModel {
  RegisterModel({
    this.user,
    this.token,
    this.message,
    this.nextAction,
    this.verificationExpiresAt,
  });

  final UserModel? user;
  final String? token;
  final String? message;
  final String? nextAction;
  final String? verificationExpiresAt;

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    final userJson = data['user'];
    return RegisterModel(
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
      verificationExpiresAt:
          data['verificationExpiresAt']?.toString() ??
          data['verification_expires_at']?.toString() ??
          json['verificationExpiresAt']?.toString() ??
          json['verification_expires_at']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'user': user?.toJson(),
    'token': token,
    'message': message,
    'nextAction': nextAction,
    'verificationExpiresAt': verificationExpiresAt,
  };
}
