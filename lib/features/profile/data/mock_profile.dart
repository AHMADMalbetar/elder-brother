class MockProfile {
  const MockProfile({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.coursesCount,
    required this.hoursCount,
    required this.avatarAsset,
  });

  final String fullName;
  final String email;
  final String phone;
  final int coursesCount;
  final int hoursCount;
  final String avatarAsset;

  MockProfile copyWith({
    String? fullName,
    String? email,
    String? phone,
    int? coursesCount,
    int? hoursCount,
    String? avatarAsset,
  }) {
    return MockProfile(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      coursesCount: coursesCount ?? this.coursesCount,
      hoursCount: hoursCount ?? this.hoursCount,
      avatarAsset: avatarAsset ?? this.avatarAsset,
    );
  }

  static const MockProfile initial = MockProfile(
    fullName: 'أحمد محمد البتار',
    email: 'ahmed.battar@example.com',
    phone: '+963 900 000 000',
    coursesCount: 12,
    hoursCount: 145,
    avatarAsset: 'assets/stitch/profile/avatar.jpg',
  );
}
