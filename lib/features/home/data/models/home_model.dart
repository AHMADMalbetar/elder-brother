import 'dart:convert';

import '../../../courses/data/models/course_summary_model.dart';

HomeModel homeModelFromJson(dynamic str) =>
    HomeModel.fromJson(str is String ? json.decode(str) : str);

class HomeModel {
  HomeModel({
    this.firstName,
    this.academicYears = const [],
    this.featuredCourses = const [],
    this.unreadNotificationsCount = 0,
  });

  final String? firstName;
  final List<AcademicYearModel> academicYears;
  final List<CourseSummaryModel> featuredCourses;
  final int unreadNotificationsCount;

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    final user = data['user'];
    final years = data['academic_years'] ?? data['academicYears'];
    final featured = data['featured_courses'] ?? data['featuredCourses'];
    return HomeModel(
      firstName: user is Map<String, dynamic>
          ? (user['first_name'] ?? user['firstName'] ?? user['full_name'])
                ?.toString()
          : null,
      academicYears: years is List
          ? years
                .whereType<Map>()
                .map(
                  (e) =>
                      AcademicYearModel.fromJson(Map<String, dynamic>.from(e)),
                )
                .toList()
          : const [],
      featuredCourses: featured is List
          ? featured
                .whereType<Map>()
                .map(
                  (e) =>
                      CourseSummaryModel.fromJson(Map<String, dynamic>.from(e)),
                )
                .toList()
          : const [],
      unreadNotificationsCount:
          _asInt(
            data['unread_notifications_count'] ??
                data['unreadNotificationsCount'],
          ) ??
          0,
    );
  }

  static int? _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse('$value');
  }
}

class AcademicYearModel {
  const AcademicYearModel({
    required this.id,
    this.title,
    this.subtitle,
    this.icon,
    this.subjectsCount = 0,
    this.sortOrder = 0,
  });

  final int id;
  final String? title;
  final String? subtitle;
  final String? icon;
  final int subjectsCount;
  final int sortOrder;

  String get idString => '$id';

  factory AcademicYearModel.fromJson(Map<String, dynamic> json) {
    return AcademicYearModel(
      id: _asInt(json['id']) ?? 0,
      title: json['title']?.toString(),
      subtitle: json['subtitle']?.toString(),
      icon: json['icon']?.toString(),
      subjectsCount:
          _asInt(json['subjects_count'] ?? json['subjectsCount']) ?? 0,
      sortOrder: _asInt(json['sort_order'] ?? json['sortOrder']) ?? 0,
    );
  }

  static int? _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse('$value');
  }
}
