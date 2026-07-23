enum DownloadStatus { downloading, paused, completed }

class MockVideoDownload {
  const MockVideoDownload({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.thumbnailUrl,
    required this.status,
    required this.progress,
    required this.downloadedBytes,
    required this.totalBytes,
    this.speedMBps,
    this.completedAt,
  });

  final String id;
  final String title;
  final String subtitle;
  final String thumbnailUrl;
  final DownloadStatus status;
  final double progress;
  final int downloadedBytes;
  final int totalBytes;
  final double? speedMBps;
  final DateTime? completedAt;

  MockVideoDownload copyWith({
    DownloadStatus? status,
    double? progress,
    int? downloadedBytes,
    double? speedMBps,
    DateTime? completedAt,
  }) {
    return MockVideoDownload(
      id: id,
      title: title,
      subtitle: subtitle,
      thumbnailUrl: thumbnailUrl,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      downloadedBytes: downloadedBytes ?? this.downloadedBytes,
      totalBytes: totalBytes,
      speedMBps: speedMBps ?? this.speedMBps,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

class MockFileDownload {
  const MockFileDownload({
    required this.id,
    required this.title,
    required this.status,
    required this.progress,
    required this.downloadedBytes,
    required this.totalBytes,
    this.speedMBps,
    this.completedAt,
  });

  final String id;
  final String title;
  final DownloadStatus status;
  final double progress;
  final int downloadedBytes;
  final int totalBytes;
  final double? speedMBps;
  final DateTime? completedAt;

  MockFileDownload copyWith({
    DownloadStatus? status,
    double? progress,
    int? downloadedBytes,
    double? speedMBps,
    DateTime? completedAt,
  }) {
    return MockFileDownload(
      id: id,
      title: title,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      downloadedBytes: downloadedBytes ?? this.downloadedBytes,
      totalBytes: totalBytes,
      speedMBps: speedMBps ?? this.speedMBps,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

abstract final class MockDownloads {
  static const _thumb1 =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuBTamrMgpvaPMESTP0Zvh7pxK7pTpuuHCIw_KY-rR1RrpTMUTeJ6QH2vOy5yiek2COjZdY7EVfV_gSNolx5SjboR-8brqxeNmAkhVYgJdvPBX0h0mMTKG_JmTr2fXzyWT731IpC7Mj5Ffy011lbh76TfO9IU1p9tV-YW7UYbcUyBtSf0MsdpgG96tRLobTnD9Joz82FNlbRbbkEbNBBcXwYjsp6AcuJOwKegDHhj8j9Lu9MFarDCycI';
  static const _thumb2 =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuA4Ut5HfWPFoOa_mc7HmUZw2B_JUULB2WH-UbcZb5NQlPbCoul1xzkDnLCnONpIpuBS-lX0yCe-0bDi3hhQT0FZrq4Aq0VrfFdBRTGhZ3JlSoyKF-ZXYHngHQ7s-IgDS21XfONVdyoeMXClUivZSHhQkPmQSwHfFz01icccSfebult4Cz5AHFQm9t7z2Hbym0xctM1Tw5xVSxNJs7nZv4bNwsD2cfeMuyCvOD-hAaAq0N0ZzOfegEtx';
  static const _thumb3 =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuBzrdmMqwOzGXSE1Cbxp-CQbWLSXluKqSaHiydZNs6rpFwQY25Zkb-G_DodPC_vRjaWzVpYSLtnS9sn83ssEQ-DjU3PWAvUs5jukhMBJtH2dhN4LKtQfeD745nR3emHS5as9RTe2XVkk1uSje61eP7mZEw1ttIwOFjrwqTz9ghaDnpMjst92M0MAwdA6qQH1RMMUxTUk0A922v0DlXKJWqqfGEvp8f-O74k59NxDzONR-S1MAseByra';
  static const _thumb4 =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuDCb3Z1Fg23XF4bGINWxns4VjOdrUJ-bYk9bvSIx7rhLzojQoHtcegbGiIS2J2Jznc6d16wjuEO-qnxvmMsX8pTbUYg08yLOUDQn6ij_LY5Z_YhcKsHUsaMJMtxJBDPqnOVFikA9YTe5BrKinmndE_4JK2zAB_qvs2113OVXDj0DkL6MOBw-0yNok38euzkkRtDKL3jtXMkuiMFAIKULvkNhobYVXKayhAFailIAvxmbBU-VQNgeT7V';

  static List<MockVideoDownload> initialVideos() {
    final now = DateTime.now();
    return [
      const MockVideoDownload(
        id: 'v1',
        title: 'أساسيات التفاضل المتقدمة',
        subtitle: 'دورة الرياضيات العليا - الفصل الرابع',
        thumbnailUrl: _thumb1,
        status: DownloadStatus.downloading,
        progress: 0.65,
        downloadedBytes: 145 * 1024 * 1024,
        totalBytes: 220 * 1024 * 1024,
        speedMBps: 2.1,
      ),
      const MockVideoDownload(
        id: 'v2',
        title: 'مقدمة في الكيمياء الحيوية',
        subtitle: 'دورة العلوم الطبية - المستوى الثاني',
        thumbnailUrl: _thumb2,
        status: DownloadStatus.paused,
        progress: 0.32,
        downloadedBytes: 88 * 1024 * 1024,
        totalBytes: 275 * 1024 * 1024,
      ),
      MockVideoDownload(
        id: 'v3',
        title: 'تطبيقات قوانين نيوتن',
        subtitle: '',
        thumbnailUrl: _thumb3,
        status: DownloadStatus.completed,
        progress: 1,
        downloadedBytes: 120 * 1024 * 1024,
        totalBytes: 120 * 1024 * 1024,
        completedAt: now.subtract(const Duration(days: 2)),
      ),
      MockVideoDownload(
        id: 'v4',
        title: 'تاريخ العصور الوسطى - الجزء الأول',
        subtitle: '',
        thumbnailUrl: _thumb4,
        status: DownloadStatus.completed,
        progress: 1,
        downloadedBytes: 340 * 1024 * 1024,
        totalBytes: 340 * 1024 * 1024,
        completedAt: now.subtract(const Duration(days: 7)),
      ),
    ];
  }

  static List<MockFileDownload> initialFiles() {
    final now = DateTime.now();
    return [
      const MockFileDownload(
        id: 'f1',
        title: 'ملخص الفصل الأول - فيزياء.pdf',
        status: DownloadStatus.downloading,
        progress: 0.28,
        downloadedBytes: 13107200, // 12.5 MB
        totalBytes: 45 * 1024 * 1024,
        speedMBps: 1.2,
      ),
      const MockFileDownload(
        id: 'f2',
        title: 'تمارين التفاضل المتقدم.pdf',
        status: DownloadStatus.paused,
        progress: 0.32,
        downloadedBytes: 5 * 1024 * 1024,
        totalBytes: 18 * 1024 * 1024,
      ),
      MockFileDownload(
        id: 'f3',
        title: 'جدول المحاضرات الأسبوعي.pdf',
        status: DownloadStatus.completed,
        progress: 1,
        downloadedBytes: 2516582, // ~2.4 MB
        totalBytes: 2516582,
        completedAt: now.subtract(const Duration(days: 2)),
      ),
      MockFileDownload(
        id: 'f4',
        title: 'كتاب الكيمياء العضوية.pdf',
        status: DownloadStatus.completed,
        progress: 1,
        downloadedBytes: 150 * 1024 * 1024,
        totalBytes: 150 * 1024 * 1024,
        completedAt: now.subtract(const Duration(days: 7)),
      ),
    ];
  }
}
