import 'dart:convert';

QrPreviewModel qrPreviewModelFromJson(dynamic str) =>
    QrPreviewModel.fromJson(str is String ? json.decode(str) : str);

class QrPreviewModel {
  QrPreviewModel({
    this.valid,
    this.courseId,
    this.courseTitle,
    this.subscriptionDurationDays,
    this.alreadySubscribed,
    this.confirmationRequired,
    this.message,
  });

  final bool? valid;
  final int? courseId;
  final String? courseTitle;
  final int? subscriptionDurationDays;
  final bool? alreadySubscribed;
  final bool? confirmationRequired;
  final String? message;

  factory QrPreviewModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    final course = data['course'];
    int? courseId;
    String? courseTitle;
    if (course is Map<String, dynamic>) {
      courseId = _asInt(course['id']);
      courseTitle = course['title']?.toString();
    }
    return QrPreviewModel(
      valid: data['valid'] as bool?,
      courseId: courseId,
      courseTitle: courseTitle,
      subscriptionDurationDays: _asInt(data['subscription_duration_days']),
      alreadySubscribed: data['already_subscribed'] as bool?,
      confirmationRequired: data['confirmation_required'] as bool? ?? true,
      message: json['message']?.toString(),
    );
  }

  static int? _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse('$value');
  }
}
