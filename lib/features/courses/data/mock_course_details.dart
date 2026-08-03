enum CourseFileType { pdf, docx }

class MockCourseVideo {
  const MockCourseVideo({
    required this.id,
    required this.backendId,
    required this.title,
    required this.duration,
    required this.thumbnailAsset,
    required this.videoUrl,
    this.watchedSeconds = 0,
    this.isLocked = false,
    this.lessonLabel,
  });

  final String id;
  final int backendId;
  final String title;
  final Duration duration;
  final String thumbnailAsset;

  /// Kept only for local UI previews. Protected playback requests a fresh
  /// signed URL using [backendId] and never persists this value.
  final String videoUrl;
  final int watchedSeconds;
  final bool isLocked;
  final String? lessonLabel;

  double get watchProgress {
    final total = duration.inSeconds;
    if (total <= 0) return 0;
    return (watchedSeconds / total).clamp(0.0, 1.0).toDouble();
  }

  MockCourseVideo copyWith({
    int? watchedSeconds,
    bool? isLocked,
  }) {
    return MockCourseVideo(
      id: id,
      backendId: backendId,
      title: title,
      duration: duration,
      thumbnailAsset: thumbnailAsset,
      videoUrl: videoUrl,
      watchedSeconds: watchedSeconds ?? this.watchedSeconds,
      isLocked: isLocked ?? this.isLocked,
      lessonLabel: lessonLabel,
    );
  }
}

class MockCourseFile {
  const MockCourseFile({
    required this.id,
    required this.title,
    required this.type,
    required this.sizeLabel,
    required this.assetPath,
    this.fileName,
  });

  final String id;
  final String title;
  final CourseFileType type;
  final String sizeLabel;
  final String assetPath;
  final String? fileName;

  String get extensionLabel => switch (type) {
        CourseFileType.pdf => 'PDF',
        CourseFileType.docx => 'DOCX',
      };

  String get outputFileName =>
      fileName ?? (type == CourseFileType.pdf ? '$id.pdf' : '$id.txt');
}

class MockCourseDetails {
  const MockCourseDetails({
    required this.id,
    required this.title,
    required this.description,
    required this.heroAsset,
    required this.progress,
    required this.videos,
    required this.files,
  });

  final String id;
  final String title;
  final String description;
  final String heroAsset;
  final double progress;
  final List<MockCourseVideo> videos;
  final List<MockCourseFile> files;

  int get videoCount => videos.length;
  int get fileCount => files.length;

  MockCourseVideo? get firstUnlockedVideo {
    for (final video in videos) {
      if (!video.isLocked) return video;
    }
    return null;
  }

  static const String sampleVideoUrl =
      'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4';

  static MockCourseDetails forCourseId(String courseId) {
    return _catalog[courseId] ?? _defaultDetails(courseId);
  }

  static MockCourseDetails withSubscriptionLock(
    MockCourseDetails details, {
    required bool isSubscribed,
  }) {
    if (isSubscribed) {
      return MockCourseDetails(
        id: details.id,
        title: details.title,
        description: details.description,
        heroAsset: details.heroAsset,
        progress: details.progress,
        videos: details.videos
            .map((video) => video.copyWith(isLocked: false))
            .toList(growable: false),
        files: details.files,
      );
    }
    return details;
  }

  static MockCourseDetails _defaultDetails(String id) {
    return MockCourseDetails(
      id: id,
      title: 'الرياضيات المتقدمة (Advanced Mathematics)',
      description:
          'انطلق في رحلة استثنائية لاستكشاف أعماق الرياضيات المتقدمة. هذه الدورة مصممة خصيصاً للطلاب الطموحين الذين يسعون للتميز الأكاديمي. سنقوم بتغطية التكامل والاشتقاق المعقد، الميكانيكا الحيوية، والنظريات الرياضية الحديثة بأسلوب "الأخ الأكبر" الذي يضمن لك الفهم العميق والقدرة على التطبيق العملي الفوري في اختباراتك.',
      heroAsset: 'assets/stitch/course_details/hero.jpg',
      progress: 0.75,
      videos: const <MockCourseVideo>[
        MockCourseVideo(
          id: 'v1',
          backendId: 15,
          title: 'المحاضرة الأولى: مقدمة في التفاضل',
          duration: Duration(minutes: 45, seconds: 20),
          thumbnailAsset: 'assets/stitch/course_details/video_1.jpg',
          videoUrl: sampleVideoUrl,
          watchedSeconds: 34 * 60,
          lessonLabel: 'الدرس الأول',
        ),
        MockCourseVideo(
          id: 'v2',
          backendId: 16,
          title: 'المحاضرة الثانية: قوانين التكامل الأساسية',
          duration: Duration(minutes: 38, seconds: 15),
          thumbnailAsset: 'assets/stitch/course_details/video_2.jpg',
          videoUrl: sampleVideoUrl,
          watchedSeconds: 38 * 60 + 15,
          lessonLabel: 'الدرس الثاني',
        ),
        MockCourseVideo(
          id: 'v3',
          backendId: 17,
          title: 'المحاضرة الثالثة: تطبيقات الميكانيكا',
          duration: Duration(minutes: 42),
          thumbnailAsset: 'assets/stitch/course_details/player_still.jpg',
          videoUrl: sampleVideoUrl,
          isLocked: true,
          lessonLabel: 'الدرس الثالث',
        ),
      ],
      files: const <MockCourseFile>[
        MockCourseFile(
          id: 'f1',
          title: 'ملخص المحاضرة الأولى - أساسيات الرياضيات',
          type: CourseFileType.pdf,
          sizeLabel: '2.4 MB',
          assetPath: 'assets/stitch/course_details/sample.pdf',
          fileName: 'lecture_1_summary.pdf',
        ),
        MockCourseFile(
          id: 'f2',
          title: 'تمارين التكامل المتقدمة',
          type: CourseFileType.docx,
          sizeLabel: '1.8 MB',
          assetPath: 'assets/stitch/course_details/sample.txt',
          fileName: 'integration_exercises.txt',
        ),
        MockCourseFile(
          id: 'f3',
          title: 'المرجع الشامل في الميكانيكا',
          type: CourseFileType.pdf,
          sizeLabel: '5.2 MB',
          assetPath: 'assets/stitch/course_details/sample.pdf',
          fileName: 'mechanics_reference.pdf',
        ),
      ],
    );
  }

  static final Map<String, MockCourseDetails> _catalog =
      <String, MockCourseDetails>{
    'course_math': _defaultDetails('course_math')._copyWith(
      title: 'دورة التصميم المعماري المتقدم',
      progress: 0.6,
    ),
    'course_physics': _defaultDetails('course_physics')._copyWith(
      title: 'فيزياء المستوى الرابع - الميكانيكا',
      progress: 0.4,
    ),
    'course_literature': _defaultDetails('course_literature')._copyWith(
      title: 'أساسيات البلاغة والنقد الأدبي',
      progress: 1.0,
    ),
    'featured_1': _defaultDetails('featured_1')._copyWith(
      title: 'دورة الذكاء الاصطناعي المتقدم',
      progress: 0,
    ),
    'featured_2': _defaultDetails('featured_2')._copyWith(
      title: 'بناء تطبيقات React الحديثة',
      progress: 0,
    ),
    'featured_3': _defaultDetails('featured_3')._copyWith(
      title: 'أساسيات حماية البيانات',
      progress: 0,
    ),
  };
}

extension on MockCourseDetails {
  MockCourseDetails _copyWith({String? title, double? progress}) {
    return MockCourseDetails(
      id: id,
      title: title ?? this.title,
      description: description,
      heroAsset: heroAsset,
      progress: progress ?? this.progress,
      videos: videos,
      files: files,
    );
  }
}
