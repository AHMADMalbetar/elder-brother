abstract final class ApiEndpoints {
  static const String health = '/api/health';

  static const String login = '/api/v1/auth/login';
  static const String register = '/api/v1/auth/register';
  static const String verifyOtp = '/api/v1/auth/verify-otp';
  static const String logout = '/api/v1/auth/logout';

  static const String me = '/api/v1/me';
  static const String avatar = '/api/v1/me/avatar';
  static const String preferences = '/api/v1/me/preferences';

  static const String home = '/api/v1/home';
  static const String academicYears = '/api/v1/academic-years';
  static String academicYearSubjects(int academicYearId) =>
      '$academicYears/$academicYearId/subjects';

  static const String courses = '/api/v1/courses';
  static const String myCourses = '/api/v1/me/courses';
  static String subjectCourses(int subjectId) =>
      '/api/v1/subjects/$subjectId/courses';
  static String courseDetails(int courseId) => '$courses/$courseId';
  static String courseContent(int courseId) => '$courses/$courseId/content';

  static const String registerDevice = '/api/v1/devices/register';

  static String videoPlayback(int videoId) =>
      '/api/v1/videos/$videoId/play-session';
  static String videoProgress(int videoId) =>
      '/api/v1/videos/$videoId/progress';
  static String videoComplete(int videoId) =>
      '/api/v1/videos/$videoId/complete';
  static String videoDownload(int videoId) =>
      '/api/v1/videos/$videoId/download-url';
  static String videoOfflineDownloads(int videoId) =>
      '/api/v1/videos/$videoId/offline-downloads';
  static String offlineDownloadComplete(String downloadId) =>
      '/api/v1/offline-downloads/$downloadId/complete';
  static String offlineDownloadRefresh(String downloadId) =>
      '/api/v1/offline-downloads/$downloadId/refresh';
  static String offlineDownload(String downloadId) =>
      '/api/v1/offline-downloads/$downloadId';
  static String fileDownload(int fileId) =>
      '/api/v1/course-files/$fileId/download-url';

  static const String notifications = '/api/v1/notifications';
  static const String unreadNotifications =
      '/api/v1/notifications/unread-count';
  static String notificationRead(String id) => '$notifications/$id/read';
  static const String markAllNotificationsRead =
      '/api/v1/notifications/read-all';

  static const String qrPreview = '/api/v1/subscriptions/qr/preview';
  static const String qrRedeem = '/api/v1/subscriptions/qr/redeem';
}
