enum CourseStatus { active, expired }

class MockCourse {
  const MockCourse({
    required this.id,
    required this.title,
    required this.thumbnailAsset,
    required this.status,
    required this.subscribedOn,
    required this.expiresOn,
  });

  final String id;
  final String title;
  final String thumbnailAsset;
  final CourseStatus status;
  final String subscribedOn;
  final String expiresOn;
}

const List<MockCourse> mockCourses = [
  MockCourse(
    id: 'course_math',
    title: 'دورة التصميم المعماري المتقدم',
    thumbnailAsset: 'assets/stitch/profile/course_1.jpg',
    status: CourseStatus.active,
    subscribedOn: '20-05-2024',
    expiresOn: '20-05-2025',
  ),
  MockCourse(
    id: 'course_physics',
    title: 'فيزياء المستوى الرابع - الميكانيكا',
    thumbnailAsset: 'assets/stitch/profile/course_2.jpg',
    status: CourseStatus.active,
    subscribedOn: '15-01-2024',
    expiresOn: '15-07-2024',
  ),
  MockCourse(
    id: 'course_literature',
    title: 'أساسيات البلاغة والنقد الأدبي',
    thumbnailAsset: 'assets/stitch/profile/course_3.jpg',
    status: CourseStatus.expired,
    subscribedOn: '01-08-2023',
    expiresOn: '01-02-2024',
  ),
];
