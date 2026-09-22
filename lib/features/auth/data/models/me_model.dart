import 'dart:convert';

import '../../../profile/data/models/preferences_model.dart';
import 'user_model.dart';

MeModel meModelFromJson(dynamic str) =>
    MeModel.fromJson(str is String ? json.decode(str) : str);

String meModelToJson(MeModel data) => json.encode(data.toJson());

class MeModel {
  MeModel({required this.user, this.preferences});

  final UserModel user;
  final PreferencesModel? preferences;

  factory MeModel.fromJson(Map<String, dynamic> json) {
    final root = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;

    final userJson = root['user'] is Map<String, dynamic>
        ? root['user'] as Map<String, dynamic>
        : root;

    PreferencesModel? prefs;
    final prefsJson = root['preferences'];
    if (prefsJson is Map<String, dynamic>) {
      prefs = PreferencesModel.fromJson(prefsJson);
    }

    return MeModel(user: UserModel.fromJson(userJson), preferences: prefs);
  }

  Map<String, dynamic> toJson() => {
    'user': user.toJson(),
    'preferences': preferences?.toJson(),
  };
}
