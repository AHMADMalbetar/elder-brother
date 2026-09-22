class UserModel {
  const UserModel({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.telegramUsername,
    this.phoneVerifiedAt,
    this.accountStatus,
    this.isPending,
    this.isApproved,
    this.isRejected,
    this.rejectionReason,
    this.accountReviewedAt,
    this.bio,
    this.timezone,
    this.locale,
    this.isActive,
    this.lastLoginAt,
    this.avatarUrl,
    this.createdAt,
    this.updatedAt,
    this.coursesCount,
    this.watchedHours,
  });

  final int? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? telegramUsername;
  final String? phoneVerifiedAt;
  final String? accountStatus;
  final bool? isPending;
  final bool? isApproved;
  final bool? isRejected;
  final String? rejectionReason;
  final String? accountReviewedAt;
  final String? bio;
  final String? timezone;
  final String? locale;
  final bool? isActive;
  final String? lastLoginAt;
  final String? avatarUrl;
  final String? createdAt;
  final String? updatedAt;
  final int? coursesCount;
  final num? watchedHours;

  bool get approved {
    final status = accountStatus?.toLowerCase();
    return isApproved == true || status == 'approved' || status == 'active';
  }

  bool get pending {
    final status = accountStatus?.toLowerCase();
    return isPending == true ||
        status == 'pending' ||
        status == 'pending_approval';
  }

  bool get rejected {
    final status = accountStatus?.toLowerCase();
    return isRejected == true || status == 'rejected';
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final status =
        json['status']?.toString() ??
        json['accountStatus']?.toString() ??
        json['account_status']?.toString();
    return UserModel(
      id: json['id'] is int ? json['id'] as int : int.tryParse('${json['id']}'),
      name:
          json['full_name']?.toString() ??
          json['fullName']?.toString() ??
          json['name']?.toString(),
      email: json['email']?.toString(),
      phone: json['phone']?.toString(),
      telegramUsername:
          json['telegramUsername']?.toString() ??
          json['telegram_username']?.toString(),
      phoneVerifiedAt:
          json['phoneVerifiedAt']?.toString() ??
          json['phone_verified_at']?.toString(),
      accountStatus: status,
      isPending: json['isPending'] as bool? ?? json['is_pending'] as bool?,
      isApproved: json['isApproved'] as bool? ?? json['is_approved'] as bool?,
      isRejected: json['isRejected'] as bool? ?? json['is_rejected'] as bool?,
      rejectionReason:
          json['rejectionReason']?.toString() ??
          json['rejection_reason']?.toString(),
      accountReviewedAt:
          json['accountReviewedAt']?.toString() ??
          json['account_reviewed_at']?.toString(),
      bio: json['bio']?.toString(),
      timezone: json['timezone']?.toString(),
      locale: json['locale']?.toString(),
      isActive: json['isActive'] as bool? ?? json['is_active'] as bool?,
      lastLoginAt:
          json['lastLoginAt']?.toString() ?? json['last_login_at']?.toString(),
      avatarUrl:
          json['avatarUrl']?.toString() ?? json['avatar_url']?.toString(),
      createdAt:
          json['createdAt']?.toString() ?? json['created_at']?.toString(),
      updatedAt:
          json['updatedAt']?.toString() ?? json['updated_at']?.toString(),
      coursesCount: json['courses_count'] is int
          ? json['courses_count'] as int
          : int.tryParse('${json['courses_count'] ?? ''}'),
      watchedHours: json['watched_hours'] is num
          ? json['watched_hours'] as num
          : num.tryParse('${json['watched_hours'] ?? ''}'),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'telegramUsername': telegramUsername,
    'phoneVerifiedAt': phoneVerifiedAt,
    'accountStatus': accountStatus,
    'isPending': isPending,
    'isApproved': isApproved,
    'isRejected': isRejected,
    'rejectionReason': rejectionReason,
    'accountReviewedAt': accountReviewedAt,
    'bio': bio,
    'timezone': timezone,
    'locale': locale,
    'isActive': isActive,
    'lastLoginAt': lastLoginAt,
    'avatarUrl': avatarUrl,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
    'coursesCount': coursesCount,
    'watchedHours': watchedHours,
  };
}
