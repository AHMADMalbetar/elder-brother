import 'dart:convert';

SubjectModel subjectModelFromJson(dynamic str) =>
    SubjectModel.fromJson(str is String ? json.decode(str) : str);

List<SubjectModel> subjectsListFromJson(dynamic str) {
  final decoded = str is String ? json.decode(str) : str;
  final data = decoded is Map<String, dynamic> ? decoded['data'] : decoded;
  List? list;
  if (data is Map<String, dynamic>) {
    list = data['subjects'] as List?;
  } else if (data is List) {
    list = data;
  }
  if (list == null) return const [];
  return list
      .whereType<Map>()
      .map((e) => SubjectModel.fromJson(Map<String, dynamic>.from(e)))
      .toList();
}

class SubjectModel {
  const SubjectModel({
    required this.id,
    this.title,
    this.imageUrl,
    this.coursesCount = 0,
  });

  final int id;
  final String? title;
  final String? imageUrl;
  final int coursesCount;

  String get idString => '$id';

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      id: _asInt(json['id']) ?? 0,
      title: json['title']?.toString(),
      imageUrl: json['image_url']?.toString() ?? json['imageUrl']?.toString(),
      coursesCount: _asInt(json['courses_count'] ?? json['coursesCount']) ?? 0,
    );
  }

  static int? _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse('$value');
  }
}
