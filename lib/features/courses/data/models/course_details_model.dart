import 'dart:convert';

import 'course_summary_model.dart';

CourseDetailsModel courseDetailsModelFromJson(dynamic str) =>
    CourseDetailsModel.fromJson(str is String ? json.decode(str) : str);

CourseContentModel courseContentModelFromJson(dynamic str) =>
    CourseContentModel.fromJson(str is String ? json.decode(str) : str);

PlaybackUrlModel playbackUrlModelFromJson(dynamic str) =>
    PlaybackUrlModel.fromJson(str is String ? json.decode(str) : str);

DownloadUrlModel downloadUrlModelFromJson(dynamic str) =>
    DownloadUrlModel.fromJson(str is String ? json.decode(str) : str);

class CourseDetailsModel {
  const CourseDetailsModel({
    required this.id,
    this.title,
    this.description,
    this.shortDescription,
    this.thumbnailUrl,
    this.thumbnailSignature,
    this.thumbnailExpiresAt,
    this.heroUrl,
    this.heroSignature,
    this.heroExpiresAt,
    this.isSubscribed = false,
    this.canViewFullContent = false,
    this.subscriptionStatus,
    this.progressPercentage = 0,
    this.subjectTitle,
  });

  final int id;
  final String? title;
  final String? description;
  final String? shortDescription;
  final String? thumbnailUrl;
  final String? thumbnailSignature;
  final DateTime? thumbnailExpiresAt;
  final String? heroUrl;
  final String? heroSignature;
  final DateTime? heroExpiresAt;
  final bool isSubscribed;
  final bool canViewFullContent;
  final String? subscriptionStatus;
  final num progressPercentage;
  final String? subjectTitle;

  String get idString => '$id';

  factory CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    final data = _dataMap(json);
    final subject = data['subject'];
    return CourseDetailsModel(
      id: _asInt(data['id']) ?? 0,
      title: data['title']?.toString(),
      description: data['description']?.toString(),
      shortDescription:
          data['short_description']?.toString() ??
          data['shortDescription']?.toString(),
      thumbnailUrl:
          data['thumbnail_url']?.toString() ?? data['thumbnailUrl']?.toString(),
      thumbnailSignature:
          data['thumbnail_signature']?.toString() ??
          data['thumbnailSignature']?.toString(),
      thumbnailExpiresAt: _asDateTime(
        data['thumbnail_expires_at'] ?? data['thumbnailExpiresAt'],
      ),
      heroUrl: data['hero_url']?.toString() ?? data['heroUrl']?.toString(),
      heroSignature:
          data['hero_signature']?.toString() ??
          data['heroSignature']?.toString(),
      heroExpiresAt: _asDateTime(
        data['hero_expires_at'] ?? data['heroExpiresAt'],
      ),
      isSubscribed: _asBool(data['is_subscribed'] ?? data['isSubscribed']),
      canViewFullContent: _asBool(
        data['can_view_full_content'] ?? data['canViewFullContent'],
      ),
      subscriptionStatus:
          data['subscription_status']?.toString() ??
          data['subscriptionStatus']?.toString(),
      progressPercentage:
          data['progress_percentage'] as num? ??
          data['progressPercentage'] as num? ??
          0,
      subjectTitle: subject is Map<String, dynamic>
          ? subject['title']?.toString()
          : data['subject_title']?.toString() ??
                data['subjectTitle']?.toString(),
    );
  }
}

class CourseContentModel {
  const CourseContentModel({
    this.course,
    this.accessStatus,
    this.progressPercentage = 0,
    this.videos = const [],
    this.files = const [],
  });

  final CourseSummaryModel? course;
  final String? accessStatus;
  final num progressPercentage;
  final List<CourseVideoModel> videos;
  final List<CourseFileModel> files;

  factory CourseContentModel.fromJson(Map<String, dynamic> json) {
    final data = _dataMap(json);
    final courseJson = data['course'];
    final course = courseJson is Map<String, dynamic>
        ? CourseSummaryModel.fromJson(courseJson)
        : null;
    final videos = data['videos'];
    final files = data['files'];
    return CourseContentModel(
      course: course,
      accessStatus:
          data['access_status']?.toString() ?? data['accessStatus']?.toString(),
      progressPercentage:
          data['progress_percentage'] as num? ??
          data['progressPercentage'] as num? ??
          0,
      videos: videos is List
          ? videos
                .whereType<Map>()
                .map(
                  (e) => CourseVideoModel.fromJson(
                    Map<String, dynamic>.from(e),
                    fallbackCourseId: course?.id,
                  ),
                )
                .toList()
          : const [],
      files: files is List
          ? files
                .whereType<Map>()
                .map(
                  (e) => CourseFileModel.fromJson(
                    Map<String, dynamic>.from(e),
                    fallbackCourseId: course?.id,
                  ),
                )
                .toList()
          : const [],
    );
  }
}

class CourseVideoModel {
  const CourseVideoModel({
    required this.id,
    this.courseId,
    this.title,
    this.lessonLabel,
    this.thumbnailUrl,
    this.thumbnailSignature,
    this.thumbnailExpiresAt,
    this.durationSeconds = 0,
    this.watchedSeconds = 0,
    this.lastPositionSeconds = 0,
    this.progressPercentage = 0,
    this.isCompleted = false,
    this.isLocked = false,
    this.isPreview = false,
    this.isDownloadable = false,
    this.sortOrder = 0,
  });

  final int id;
  final int? courseId;
  final String? title;
  final String? lessonLabel;
  final String? thumbnailUrl;
  final String? thumbnailSignature;
  final DateTime? thumbnailExpiresAt;
  final int durationSeconds;
  final int watchedSeconds;
  final int lastPositionSeconds;
  final num progressPercentage;
  final bool isCompleted;
  final bool isLocked;
  final bool isPreview;
  final bool isDownloadable;
  final int sortOrder;

  String get idString => '$id';

  factory CourseVideoModel.fromJson(
    Map<String, dynamic> json, {
    int? fallbackCourseId,
  }) {
    return CourseVideoModel(
      id: _asInt(json['id']) ?? 0,
      courseId:
          _asInt(json['course_id'] ?? json['courseId']) ?? fallbackCourseId,
      title: json['title']?.toString(),
      lessonLabel:
          json['lesson_label']?.toString() ?? json['lessonLabel']?.toString(),
      thumbnailUrl:
          json['thumbnail_url']?.toString() ?? json['thumbnailUrl']?.toString(),
      thumbnailSignature:
          json['thumbnail_signature']?.toString() ??
          json['thumbnailSignature']?.toString(),
      thumbnailExpiresAt: _asDateTime(
        json['thumbnail_expires_at'] ?? json['thumbnailExpiresAt'],
      ),
      durationSeconds:
          _asInt(json['duration_seconds'] ?? json['durationSeconds']) ?? 0,
      watchedSeconds:
          _asInt(json['watched_seconds'] ?? json['watchedSeconds']) ?? 0,
      lastPositionSeconds:
          _asInt(
            json['last_position_seconds'] ?? json['lastPositionSeconds'],
          ) ??
          0,
      progressPercentage:
          json['progress_percentage'] as num? ??
          json['progressPercentage'] as num? ??
          0,
      isCompleted: _asBool(json['is_completed'] ?? json['isCompleted']),
      isLocked: _asBool(json['is_locked'] ?? json['isLocked']),
      isPreview: _asBool(json['is_preview'] ?? json['isPreview']),
      isDownloadable: _asBool(
        json['is_downloadable'] ?? json['isDownloadable'],
      ),
      sortOrder: _asInt(json['sort_order'] ?? json['sortOrder']) ?? 0,
    );
  }
}

class CourseFileModel {
  const CourseFileModel({
    required this.id,
    this.courseId,
    this.title,
    this.originalName,
    this.extension,
    this.mimeType,
    this.sizeBytes = 0,
    this.sizeLabel,
    this.downloadUrl,
    this.signature,
    this.expiresAt,
    this.storage,
    this.password,
    this.isDownloadable = false,
    this.isLocked = false,
    this.sortOrder = 0,
  });

  final int id;
  final int? courseId;
  final String? title;
  final String? originalName;
  final String? extension;
  final String? mimeType;
  final int sizeBytes;
  final String? sizeLabel;
  final String? downloadUrl;
  final String? signature;
  final DateTime? expiresAt;
  final String? storage;
  final String? password;
  final bool isDownloadable;
  final bool isLocked;
  final int sortOrder;

  String get idString => '$id';

  factory CourseFileModel.fromJson(
    Map<String, dynamic> json, {
    int? fallbackCourseId,
  }) {
    return CourseFileModel(
      id: _asInt(json['id']) ?? 0,
      courseId:
          _asInt(json['course_id'] ?? json['courseId']) ?? fallbackCourseId,
      title: json['title']?.toString(),
      originalName:
          json['original_name']?.toString() ?? json['originalName']?.toString(),
      extension: json['extension']?.toString(),
      mimeType: json['mime_type']?.toString() ?? json['mimeType']?.toString(),
      sizeBytes: _asInt(json['size_bytes'] ?? json['sizeBytes']) ?? 0,
      sizeLabel:
          json['size_label']?.toString() ?? json['sizeLabel']?.toString(),
      downloadUrl:
          json['download_url']?.toString() ?? json['downloadUrl']?.toString(),
      signature: json['signature']?.toString(),
      expiresAt: _asDateTime(json['expires_at'] ?? json['expiresAt']),
      storage: json['storage']?.toString(),
      password: json['password']?.toString(),
      isDownloadable: _asBool(
        json['is_downloadable'] ?? json['isDownloadable'],
      ),
      isLocked: _asBool(json['is_locked'] ?? json['isLocked']),
      sortOrder: _asInt(json['sort_order'] ?? json['sortOrder']) ?? 0,
    );
  }
}

class PlaybackUrlModel {
  const PlaybackUrlModel({
    this.streamUrl,
    this.signature,
    this.expiresAt,
    this.format,
    this.storage,
    this.supportsRange = false,
    this.startPositionSeconds = 0,
    this.durationSeconds = 0,
    this.headers = const {},
    this.serverTime,
  });

  final String? streamUrl;
  final String? signature;
  final DateTime? expiresAt;
  final String? format;
  final String? storage;
  final bool supportsRange;
  final int startPositionSeconds;
  final int durationSeconds;
  final Map<String, String> headers;
  final DateTime? serverTime;

  String? get url => streamUrl;

  bool get isHls => format?.toLowerCase() == 'hls';

  bool get isMp4 => format?.toLowerCase() == 'mp4';

  factory PlaybackUrlModel.fromJson(Map<String, dynamic> json) {
    final data = _dataMap(json);
    return PlaybackUrlModel(
      streamUrl:
          data['stream_url']?.toString() ??
          data['playback_url']?.toString() ??
          data['streamUrl']?.toString() ??
          data['playbackUrl']?.toString() ??
          data['url']?.toString(),
      signature: data['signature']?.toString(),
      expiresAt: _asDateTime(data['expires_at'] ?? data['expiresAt']),
      format: data['format']?.toString(),
      storage: data['storage']?.toString(),
      supportsRange: _asBool(data['supports_range'] ?? data['supportsRange']),
      startPositionSeconds:
          _asInt(
            data['start_position_seconds'] ??
                data['startPositionSeconds'] ??
                data['start'],
          ) ??
          0,
      durationSeconds:
          _asInt(data['duration_seconds'] ?? data['durationSeconds']) ?? 0,
      headers: _asStringMap(data['headers']),
      serverTime: _asDateTime(data['server_time'] ?? data['serverTime']),
    );
  }
}

class DownloadUrlModel {
  const DownloadUrlModel({
    this.downloadUrl,
    this.signature,
    this.expiresAt,
    this.fileName,
    this.mimeType,
    this.extension,
    this.sizeBytes = 0,
    this.quality,
    this.checksum,
    this.storage,
    this.headers = const {},
    this.password,
  });

  final String? downloadUrl;
  final String? signature;
  final DateTime? expiresAt;
  final String? fileName;
  final String? mimeType;
  final String? extension;
  final int sizeBytes;
  final String? quality;
  final String? checksum;
  final String? storage;
  final Map<String, String> headers;
  final String? password;

  String? get url => downloadUrl;

  factory DownloadUrlModel.fromJson(Map<String, dynamic> json) {
    final data = _dataMap(json);
    return DownloadUrlModel(
      downloadUrl:
          data['download_url']?.toString() ??
          data['downloadUrl']?.toString() ??
          data['url']?.toString(),
      signature: data['signature']?.toString(),
      expiresAt: _asDateTime(data['expires_at'] ?? data['expiresAt']),
      fileName:
          data['filename']?.toString() ??
          data['file_name']?.toString() ??
          data['fileName']?.toString(),
      mimeType: data['mime_type']?.toString() ?? data['mimeType']?.toString(),
      extension: data['extension']?.toString(),
      sizeBytes: _asInt(data['size_bytes'] ?? data['sizeBytes']) ?? 0,
      quality: data['quality']?.toString(),
      checksum: data['checksum']?.toString(),
      storage: data['storage']?.toString(),
      headers: _asStringMap(data['headers']),
      password: data['password']?.toString(),
    );
  }
}

Map<String, dynamic> _dataMap(Map<String, dynamic> json) {
  final data = json['data'];
  return data is Map<String, dynamic> ? data : json;
}

int? _asInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value == null) return null;
  return int.tryParse('$value');
}

bool _asBool(dynamic value) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  final text = value?.toString().toLowerCase();
  return text == 'true' || text == '1' || text == 'yes';
}

DateTime? _asDateTime(dynamic value) {
  if (value is DateTime) return value;
  if (value == null) return null;
  return DateTime.tryParse(value.toString());
}

Map<String, String> _asStringMap(dynamic value) {
  if (value is! Map) return const {};
  return value.map(
    (key, dynamic value) => MapEntry(key.toString(), value?.toString() ?? ''),
  );
}
