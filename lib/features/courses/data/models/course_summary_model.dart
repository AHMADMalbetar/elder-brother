import 'dart:convert';

CourseSummaryModel courseSummaryModelFromJson(dynamic str) =>
    CourseSummaryModel.fromJson(str is String ? json.decode(str) : str);

List<CourseSummaryModel> courseSummaryListFromJson(dynamic str) {
  final decoded = str is String ? json.decode(str) : str;
  final courses = _extractCourseList(decoded);
  if (courses == null) return const [];
  return courses
      .whereType<Map>()
      .map((e) => CourseSummaryModel.fromJson(Map<String, dynamic>.from(e)))
      .toList();
}

List? _extractCourseList(dynamic decoded) {
  if (decoded is List) return decoded;
  if (decoded is! Map) return null;

  final data = decoded['data'];
  if (data is List) return data;
  if (data is Map && data['courses'] is List) return data['courses'] as List;

  return null;
}

class CourseSummaryModel {
  const CourseSummaryModel({
    required this.id,
    this.subjectId,
    this.slug,
    this.title,
    this.shortDescription,
    this.thumbnailUrl,
    this.thumbnailSignature,
    this.thumbnailExpiresAt,
    this.isFeatured = false,
    this.isSubscribed = false,
    this.subscriptionStatus,
    this.progressPercentage = 0,
    this.videosCount = 0,
    this.filesCount = 0,
    this.totalDurationSeconds = 0,
    this.watchedHours,
    this.publishedAt,
    this.startsAt,
    this.expiresAt,
  });

  final int id;
  final int? subjectId;
  final String? slug;
  final String? title;
  final String? shortDescription;
  final String? thumbnailUrl;
  final String? thumbnailSignature;
  final DateTime? thumbnailExpiresAt;
  final bool isFeatured;
  final bool isSubscribed;
  final String? subscriptionStatus;
  final num progressPercentage;
  final int videosCount;
  final int filesCount;
  final int totalDurationSeconds;
  final num? watchedHours;
  final String? publishedAt;
  final String? startsAt;
  final String? expiresAt;

  String get idString => '$id';

  bool get isActive =>
      isSubscribed || subscriptionStatus?.toLowerCase() == 'active';

  factory CourseSummaryModel.fromJson(Map<String, dynamic> json) {
    final course = json['course'] is Map<String, dynamic>
        ? json['course'] as Map<String, dynamic>
        : json;
    return CourseSummaryModel(
      id: _asInt(course['id']) ?? 0,
      subjectId: _asInt(course['subject_id'] ?? course['subjectId']),
      slug: course['slug']?.toString(),
      title: course['title']?.toString(),
      shortDescription:
          course['short_description']?.toString() ??
          course['shortDescription']?.toString(),
      thumbnailUrl:
          course['thumbnail_url']?.toString() ??
          course['thumbnailUrl']?.toString(),
      thumbnailSignature:
          course['thumbnail_signature']?.toString() ??
          course['thumbnailSignature']?.toString(),
      thumbnailExpiresAt: _asDateTime(
        course['thumbnail_expires_at'] ?? course['thumbnailExpiresAt'],
      ),
      isFeatured: course['is_featured'] == true || course['isFeatured'] == true,
      isSubscribed:
          course['is_subscribed'] == true || course['isSubscribed'] == true,
      subscriptionStatus:
          course['subscription_status']?.toString() ??
          course['subscriptionStatus']?.toString() ??
          json['status']?.toString(),
      progressPercentage:
          course['progress_percentage'] as num? ??
          course['progressPercentage'] as num? ??
          json['progress_percentage'] as num? ??
          0,
      videosCount: _asInt(course['videos_count'] ?? course['videosCount']) ?? 0,
      filesCount: _asInt(course['files_count'] ?? course['filesCount']) ?? 0,
      totalDurationSeconds:
          _asInt(
            course['total_duration_seconds'] ?? course['totalDurationSeconds'],
          ) ??
          0,
      watchedHours: _asNum(
        json['watched_hours'] ??
            json['watchedHours'] ??
            course['watched_hours'] ??
            course['watchedHours'],
      ),
      publishedAt:
          course['published_at']?.toString() ??
          course['publishedAt']?.toString(),
      startsAt: json['starts_at']?.toString() ?? json['startsAt']?.toString(),
      expiresAt:
          json['expires_at']?.toString() ?? json['expiresAt']?.toString(),
    );
  }

  static int? _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse('$value');
  }

  static num? _asNum(dynamic value) {
    if (value is num) return value;
    return num.tryParse('$value');
  }

  static DateTime? _asDateTime(dynamic value) {
    if (value is DateTime) return value;
    if (value == null) return null;
    return DateTime.tryParse(value.toString());
  }
}
