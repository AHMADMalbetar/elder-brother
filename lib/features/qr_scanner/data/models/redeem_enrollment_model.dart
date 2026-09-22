import 'dart:convert';

RedeemEnrollmentModel redeemEnrollmentModelFromJson(dynamic str) =>
    RedeemEnrollmentModel.fromJson(str is String ? json.decode(str) : str);

class RedeemEnrollmentModel {
  RedeemEnrollmentModel({this.id, this.courseId, this.status, this.message});

  final int? id;
  final int? courseId;
  final String? status;
  final String? message;

  String get courseIdString => '${courseId ?? id ?? ''}';

  factory RedeemEnrollmentModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    final course = data['course'];
    final subscription = data['subscription'];
    int? courseId = _asInt(data['courseId'] ?? data['course_id']);
    if (courseId == null && course is Map<String, dynamic>) {
      courseId = _asInt(course['id']);
    }
    if (courseId == null && subscription is Map<String, dynamic>) {
      final nestedCourse = subscription['course'];
      if (nestedCourse is Map<String, dynamic>) {
        courseId = _asInt(nestedCourse['id']);
      }
      courseId ??= _asInt(subscription['course_id']);
    }
    return RedeemEnrollmentModel(
      id: _asInt(
        data['id'] ??
            (subscription is Map<String, dynamic> ? subscription['id'] : null),
      ),
      courseId: courseId,
      status:
          data['status']?.toString() ??
          (subscription is Map<String, dynamic>
              ? subscription['status']?.toString()
              : null),
      message: json['message']?.toString(),
    );
  }

  static int? _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse('$value');
  }
}
