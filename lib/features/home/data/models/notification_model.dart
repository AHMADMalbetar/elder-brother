import 'dart:convert';

NotificationModel notificationModelFromJson(dynamic str) =>
    NotificationModel.fromJson(str is String ? json.decode(str) : str);

List<NotificationModel> notificationsListFromJson(dynamic str) {
  final decoded = str is String ? json.decode(str) : str;
  final data = decoded is Map<String, dynamic> ? decoded['data'] : decoded;
  if (data is! List) return const [];
  return data
      .whereType<Map>()
      .map((e) => NotificationModel.fromJson(Map<String, dynamic>.from(e)))
      .toList();
}

class NotificationModel {
  NotificationModel({
    required this.id,
    this.type,
    this.title,
    this.body,
    this.imageUrl,
    this.actionType,
    this.actionId,
    this.isRead = false,
    this.createdAt,
  });

  final String id;
  final String? type;
  final String? title;
  final String? body;
  final String? imageUrl;
  final String? actionType;
  final int? actionId;
  final bool isRead;
  final String? createdAt;

  NotificationModel copyWith({bool? isRead}) {
    return NotificationModel(
      id: id,
      type: type,
      title: title,
      body: body,
      imageUrl: imageUrl,
      actionType: actionType,
      actionId: actionId,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt,
    );
  }

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: '${json['id']}',
      type: json['type']?.toString(),
      title: json['title']?.toString(),
      body: json['body']?.toString(),
      imageUrl: json['image_url']?.toString() ?? json['imageUrl']?.toString(),
      actionType:
          json['action_type']?.toString() ?? json['actionType']?.toString(),
      actionId: _asInt(json['action_id'] ?? json['actionId']),
      isRead: json['is_read'] == true || json['isRead'] == true,
      createdAt:
          json['created_at']?.toString() ?? json['createdAt']?.toString(),
    );
  }

  static int? _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse('$value');
  }
}

class UnreadCountModel {
  UnreadCountModel({this.count = 0});

  final int count;

  factory UnreadCountModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    return UnreadCountModel(count: _asInt(data['count']) ?? 0);
  }

  static int? _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse('$value');
  }
}

UnreadCountModel unreadCountModelFromJson(dynamic str) =>
    UnreadCountModel.fromJson(str is String ? json.decode(str) : str);
