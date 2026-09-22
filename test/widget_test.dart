import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:dio/dio.dart';
import 'package:elder_brother/core/network/api_endpoints.dart';
import 'package:elder_brother/core/network/media_request_headers.dart';
import 'package:elder_brother/core/network/network_log_interceptor.dart';
import 'package:elder_brother/core/theme/app_theme.dart';
import 'package:elder_brother/features/auth/data/models/register_model.dart';
import 'package:elder_brother/features/auth/domain/usecases/login_use_case.dart';
import 'package:elder_brother/features/auth/domain/usecases/register_use_case.dart';
import 'package:elder_brother/features/auth/view/widgets/auth_form_fields.dart';
import 'package:elder_brother/features/courses/data/models/course_details_model.dart';
import 'package:elder_brother/features/courses/data/video_stream_playback_policy.dart';
import 'package:elder_brother/features/courses/domain/usecases/save_video_progress_use_case.dart';
import 'package:elder_brother/features/courses/view/widgets/course_file_tile.dart';
import 'package:elder_brother/features/courses/view/widgets/course_video_aspect_mode.dart';
import 'package:elder_brother/features/courses/view/widgets/course_video_player_controls.dart';
import 'package:elder_brother/features/courses/view/widgets/course_video_tile.dart';
import 'package:elder_brother/features/downloads/data/download_error_sanitizer.dart';
import 'package:elder_brother/features/downloads/data/downloaded_media_validator.dart';
import 'package:elder_brother/features/downloads/data/models/downloaded_media_record.dart';
import 'package:elder_brother/features/downloads/view/downloads_tab_content.dart';
import 'package:elder_brother/features/qr_scanner/domain/usecases/redeem_enrollment_code_use_case.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const sharedPreferencesChannel = MethodChannel(
    'plugins.flutter.io/shared_preferences',
  );

  setUpAll(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(sharedPreferencesChannel, (call) async {
          if (call.method == 'getAll') return <String, Object>{};
          return true;
        });
    await EasyLocalization.ensureInitialized();
  });

  tearDownAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(sharedPreferencesChannel, null);
  });

  testWidgets(
    'AuthPhoneField filters digits, counts to 9, and keeps code LTR',
    (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);

      await _pumpPhoneField(tester, controller);

      expect(find.text('0/9'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'abc1234567890');
      await tester.pump();

      expect(controller.text, '123456789');
      expect(find.text('9/9'), findsOneWidget);

      final countryCodeFinder = find.byKey(
        const ValueKey('auth_country_code_direction'),
      );
      final countryCodeDirection = tester.widget<Directionality>(
        countryCodeFinder,
      );
      final countryCodeText = tester.widget<Text>(
        find.descendant(of: countryCodeFinder, matching: find.byType(Text)),
      );

      expect(countryCodeDirection.textDirection, ui.TextDirection.ltr);
      expect(countryCodeText.data, '+963');
    },
  );

  test('LoginParams serializes optional device name', () {
    expect(
      LoginParams(
        phone: '+963900000000',
        password: 'secret',
        deviceName: 'Samsung SM-A525F',
      ).getBody(),
      containsPair('device_name', 'Samsung SM-A525F'),
    );

    expect(
      LoginParams(phone: '+963900000000', password: 'secret').getBody(),
      isNot(contains('device_name')),
    );

    expect(
      LoginParams(
        phone: '+963900000000',
        password: 'secret',
        deviceName: '',
      ).getBody(),
      isNot(contains('device_name')),
    );
  });

  test('RegisterParams serializes optional device name', () {
    expect(
      RegisterParams(
        fullName: 'Learner',
        phone: '+963900000000',
        telegramUsername: '@learner',
        password: 'secret',
        deviceName: 'iPhone 15',
      ).getBody(),
      containsPair('device_name', 'iPhone 15'),
    );

    expect(
      RegisterParams(
        fullName: 'Learner',
        phone: '+963900000000',
        telegramUsername: '@learner',
        password: 'secret',
      ).getBody(),
      isNot(contains('device_name')),
    );

    expect(
      RegisterParams(
        fullName: 'Learner',
        phone: '+963900000000',
        telegramUsername: '@learner',
        password: 'secret',
        deviceName: '',
      ).getBody(),
      isNot(contains('device_name')),
    );
  });

  test('RegisterModel parses wrapped token and next action', () {
    final model = RegisterModel.fromJson(const {
      'message': 'Created',
      'data': {
        'access_token': 'new-register-token',
        'next_action': 'await_admin_approval',
        'verification_expires_at': '2026-07-30T10:00:00+00:00',
        'user': {'id': 12, 'full_name': 'Learner'},
      },
    });

    expect(model.token, 'new-register-token');
    expect(model.nextAction, 'await_admin_approval');
    expect(model.verificationExpiresAt, '2026-07-30T10:00:00+00:00');
    expect(model.message, 'Created');
    expect(model.user?.id, 12);
  });

  test('Register success routes to waiting activation for this version', () {
    final registerSource = File(
      'lib/features/auth/view/register_screen.dart',
    ).readAsStringSync();
    final splashSource = File(
      'lib/features/auth/view/splash_screen.dart',
    ).readAsStringSync();

    expect(
      registerSource,
      contains("context.pushRouteAndRemoveUntil('/waiting-activation')"),
    );
    expect(
      registerSource,
      isNot(contains("context.pushRouteAndRemoveUntil('/verification')")),
    );
    expect(
      splashSource,
      isNot(contains("context.pushRouteAndRemoveUntil('/verification')")),
    );
  });

  test('ApiEndpoints builds existing screen routes', () {
    expect(ApiEndpoints.login, '/api/v1/auth/login');
    expect(ApiEndpoints.home, '/api/v1/home');
    expect(
      ApiEndpoints.academicYearSubjects(7),
      '/api/v1/academic-years/7/subjects',
    );
    expect(ApiEndpoints.subjectCourses(12), '/api/v1/subjects/12/courses');
    expect(ApiEndpoints.courseDetails(9), '/api/v1/courses/9');
    expect(ApiEndpoints.courseContent(9), '/api/v1/courses/9/content');
    expect(ApiEndpoints.notifications, '/api/v1/notifications');
    expect(
      ApiEndpoints.notificationRead('abc'),
      '/api/v1/notifications/abc/read',
    );
    expect(ApiEndpoints.qrPreview, '/api/v1/subscriptions/qr/preview');
    expect(ApiEndpoints.qrRedeem, '/api/v1/subscriptions/qr/redeem');
  });

  test(
    'QR scanner auto-redeems captured codes without preview confirmation',
    () {
      final scannerSource = File(
        'lib/features/qr_scanner/view/qr_scanner_tab_screen.dart',
      ).readAsStringSync();

      expect(
        scannerSource,
        contains('_qrBloc.add(RedeemCodeEvent(code: raw.trim()))'),
      );
      expect(scannerSource, contains('.map((b) => b.rawValue?.trim())'));
      expect(
        scannerSource,
        isNot(contains('_qrBloc.add(PreviewCodeEvent(code: raw.trim()))')),
      );
      expect(scannerSource, isNot(contains('_showPreviewConfirm')));
      expect(scannerSource, isNot(contains('previewStatus')));
      expect(scannerSource, isNot(contains('qr_scanner.preview_title')));
    },
  );

  test('QR scanner uses reliable full-preview detection settings', () {
    final scannerSource = File(
      'lib/features/qr_scanner/view/qr_scanner_tab_screen.dart',
    ).readAsStringSync();

    expect(scannerSource, contains('detectionSpeed: DetectionSpeed.normal'));
    expect(scannerSource, contains('detectionTimeoutMs: 350'));
    expect(scannerSource, isNot(contains('DetectionSpeed.noDuplicates')));
    expect(scannerSource, contains('autoZoom: true'));
    expect(scannerSource, contains('tapToFocus: true'));
    expect(scannerSource, isNot(contains('scanWindow:')));
  });

  test('RedeemEnrollmentCodeParams confirms redemption by default', () {
    expect(RedeemEnrollmentCodeParams(code: 'course-qr').getBody(), {
      'code': 'course-qr',
      'confirm': true,
    });
  });

  test('SaveVideoProgressParams includes required duration seconds', () {
    expect(
      SaveVideoProgressParams(
        videoId: 4,
        positionSeconds: 3,
        watchedSeconds: 3,
        durationSeconds: 120,
      ).getBody(),
      {'position_seconds': 3, 'watched_seconds': 3, 'duration_seconds': 120},
    );
  });

  test('NetworkLogInterceptor formats and redacts network details', () {
    final interceptor = NetworkLogInterceptor(log: (_) {});
    final options = RequestOptions(
      baseUrl: 'https://example.test',
      path: '/api/v1/home',
      method: 'GET',
      queryParameters: const {'featured_limit': 10},
      headers: const {
        'Authorization': 'Bearer secret-token',
        'Accept-Language': 'ar',
      },
    );

    final requestLog = interceptor.formatRequest(options);
    expect(requestLog, contains('ELDER API REQUEST GET'));
    expect(requestLog, contains('https://example.test/api/v1/home'));
    expect(requestLog, contains('featured_limit'));
    expect(requestLog, contains('<redacted>'));
    expect(requestLog, isNot(contains('secret-token')));

    final responseLog = interceptor.formatResponse(
      Response(
        requestOptions: options,
        statusCode: 200,
        data: const {'success': true},
      ),
    );
    expect(responseLog, contains('ELDER API RESPONSE [200]'));
    expect(responseLog, contains('"success": true'));

    final errorLog = interceptor.formatError(
      DioException(
        requestOptions: options,
        message: 'boom',
        response: Response(
          requestOptions: options,
          statusCode: 500,
          data: const {'message': 'Server error.'},
        ),
      ),
    );
    expect(errorLog, contains('ELDER API ERROR GET'));
    expect(errorLog, contains('Server error.'));
  });

  test(
    'Arabic translations do not contain literal question mark fallbacks',
    () {
      final raw = File('assets/translations/ar.json').readAsStringSync();
      expect(raw, isNot(contains('???')));
    },
  );

  test('Download error sanitizer hides HTML and preserves plain text', () {
    expect(
      sanitizeDownloadErrorMessage('<!DOCTYPE html><html></html>'),
      isNull,
    );
    expect(
      sanitizeDownloadErrorMessage(
        'TaskHttpException, response code 403: <DOCTYPE html!>',
      ),
      isNull,
    );
    expect(
      sanitizeDownloadErrorMessage('{"success":false,"message":"No file"}'),
      isNull,
    );
    expect(
      sanitizeDownloadErrorMessage('Signed URL expired'),
      'Signed URL expired',
    );
  });

  test('Downloaded video validator rejects saved error payloads', () {
    final mp4Prefix = <int>[
      0,
      0,
      0,
      24,
      ...ascii.encode('ftyp'),
      ...ascii.encode('isom'),
      0,
      0,
      2,
      0,
      ...ascii.encode('isomiso2'),
    ];

    expect(
      downloadedVideoPrefixLooksInvalid(mp4Prefix, fileLength: 4096),
      isFalse,
    );
    expect(
      downloadedVideoPrefixLooksInvalid(<int>[
        0,
        0,
        0,
        24,
        ...ascii.encode('styp'),
        ...ascii.encode('msdh'),
      ], fileLength: 4096),
      isFalse,
    );
    expect(
      downloadedVideoPrefixLooksInvalid(
        utf8.encode('<!DOCTYPE html><html></html>'),
        fileLength: 4096,
      ),
      isTrue,
    );
    expect(
      downloadedVideoPrefixLooksInvalid(
        utf8.encode('{"message":"VIDEO_SOURCE_NOT_FOUND"}'),
        fileLength: 4096,
      ),
      isTrue,
    );
    expect(
      downloadResponseLooksInvalid(
        DownloadedMediaType.video,
        responseBody: '{"message":"VIDEO_SOURCE_NOT_FOUND"}',
      ),
      isTrue,
    );
    expect(
      downloadResponseLooksInvalid(
        DownloadedMediaType.video,
        mimeType: 'application/json',
      ),
      isFalse,
    );
    expect(
      downloadResponseLooksInvalid(
        DownloadedMediaType.file,
        mimeType: 'text/html; charset=UTF-8',
      ),
      isFalse,
    );
    expect(
      downloadResponseLooksInvalid(
        DownloadedMediaType.file,
        responseBody: '<!DOCTYPE html><html></html>',
      ),
      isTrue,
    );
  });

  test(
    'Completed download validation only rejects definite bad payloads',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'elder-download-test',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          try {
            await tempDir.delete(recursive: true);
          } on Object {
            // Windows can briefly hold a just-read temp file open.
          }
        }
      });

      final videoRecord = DownloadedMediaRecord()
        ..mediaKey = 'video:1'
        ..type = DownloadedMediaType.video;
      final videoFile = File('${tempDir.path}/tiny-binary.mp4');
      await videoFile.writeAsBytes(<int>[0, 1, 2, 3, 4, 5]);

      expect(
        await downloadedMediaFileHasInvalidPayload(
          videoRecord,
          videoFile.path,
          responseBody: '<!DOCTYPE html><html></html>',
        ),
        isTrue,
      );

      expect(
        await downloadedMediaFileHasInvalidPayload(
          videoRecord,
          videoFile.path,
          responseBody: null,
        ),
        isFalse,
      );

      expect(
        downloadedVideoPrefixHasInvalidPayload(
          utf8.encode('#EXTM3U\n#EXT-X-VERSION:3'),
        ),
        isTrue,
      );
    },
  );

  test(
    'Media request headers strip response headers and add safe defaults',
    () {
      final headers = buildMediaRequestHeaders(
        url: 'https://elder-brothers.mustafafares.com/api/v1/videos/1/stream',
        sourceHeaders: const {'Accept-Ranges': 'bytes', 'X-Signed': 'yes'},
        accept: 'video/*,*/*',
      );

      expect(headers, containsPair('X-Signed', 'yes'));
      expect(headers, containsPair('Accept-Language', 'ar'));
      expect(headers, containsPair('Accept', 'video/*,*/*'));
      expect(headers.containsKey('Accept-Ranges'), isFalse);
      expect(headers.containsKey('Authorization'), isFalse);
    },
  );

  test('Video stream policy refreshes once for 403 stream failures', () async {
    final policy = VideoStreamPlaybackPolicy();
    var probeCount = 0;

    Future<int?> forbiddenProbe(Uri uri) async {
      probeCount += 1;
      return HttpStatus.forbidden;
    }

    final first = await policy.actionForFailure(
      streamUrl:
          'https://elder-brothers.mustafafares.com/api/v1/videos/5/stream?expires=1785301385&signature=abc',
      probe: forbiddenProbe,
    );
    final second = await policy.actionForFailure(
      streamUrl:
          'https://elder-brothers.mustafafares.com/api/v1/videos/5/stream?expires=1785301385&signature=abc',
      probe: forbiddenProbe,
    );

    expect(first, VideoStreamFailureAction.refreshPlaybackUrl);
    expect(second, VideoStreamFailureAction.genericError);
    expect(policy.refreshAttempted, isTrue);
    expect(probeCount, 2);
  });

  test('Video stream policy maps source missing and generic failures', () async {
    final sourceMissing = await VideoStreamPlaybackPolicy().actionForFailure(
      streamUrl:
          'https://elder-brothers.mustafafares.com/api/v1/videos/5/stream?expires=1785301385&signature=abc',
      probe: (_) async => HttpStatus.notFound,
    );
    final generic = await VideoStreamPlaybackPolicy().actionForFailure(
      streamUrl:
          'https://elder-brothers.mustafafares.com/api/v1/videos/5/stream?expires=1785301385&signature=abc',
      probe: (_) async => HttpStatus.internalServerError,
    );

    expect(sourceMissing, VideoStreamFailureAction.sourceMissing);
    expect(
      playerErrorKeyForStreamFailure(sourceMissing),
      'courses.player_source_missing',
    );
    expect(generic, VideoStreamFailureAction.genericError);
    expect(playerErrorKeyForStreamFailure(generic), 'courses.player_error');
  });

  test('Signed stream URLs refresh only near expiration', () {
    final expiresAt = DateTime(2026, 7, 29, 5);

    expect(
      shouldRefreshSignedVideoUrl(
        expiresAt,
        now: expiresAt.subtract(const Duration(seconds: 31)),
      ),
      isFalse,
    );
    expect(
      shouldRefreshSignedVideoUrl(
        expiresAt,
        now: expiresAt.subtract(const Duration(seconds: 29)),
      ),
      isTrue,
    );
  });

  test(
    'Course video player uses signed stream URL without request headers',
    () {
      final playerSource = File(
        'lib/features/courses/view/course_video_player_screen.dart',
      ).readAsStringSync();
      final detailsSource = File(
        'lib/features/courses/view/course_details_screen.dart',
      ).readAsStringSync();

      expect(playerSource, contains('BetterPlayerDataSource.network('));
      expect(playerSource, isNot(contains('httpHeaders:')));
      expect(playerSource, isNot(contains('buildMediaRequestHeaders')));
      expect(playerSource, contains('useCache: false'));
      expect(detailsSource, isNot(contains('headers: playback.headers')));
    },
  );

  testWidgets('DownloadsTabContent renders empty tabs without mock records', (
    tester,
  ) async {
    await _pumpLocalizedWidget(
      tester,
      const DownloadsTabContent(),
      startLocale: const Locale('en'),
      textDirection: ui.TextDirection.ltr,
    );

    expect(find.text('No downloaded videos yet'), findsOneWidget);
    expect(find.text('Downloading'), findsNothing);
    expect(find.text('Completed'), findsNothing);

    await tester.tap(find.text('Files'));
    await tester.pumpAndSettle();

    expect(find.text('No downloaded files yet'), findsOneWidget);
  });

  testWidgets('Course media tiles show and hide download actions correctly', (
    tester,
  ) async {
    const notDownloadedVideoKey = ValueKey('not_downloaded_video');
    const notDownloadableVideoKey = ValueKey('not_downloadable_video');
    const downloadedVideoKey = ValueKey('downloaded_video');
    const downloadableFileKey = ValueKey('downloadable_file');
    const notDownloadableFileKey = ValueKey('not_downloadable_file');
    const downloadedFileKey = ValueKey('downloaded_file');
    var downloadTapped = false;
    var fileDownloadTapped = false;
    var fileOpened = false;

    await _pumpPlainWidget(
      tester,
      SingleChildScrollView(
        child: Column(
          children: [
            CourseVideoTile(
              key: notDownloadedVideoKey,
              video: const CourseVideoModel(
                id: 4,
                title: 'Lecture 4',
                durationSeconds: 2940,
                watchedSeconds: 2940,
                progressPercentage: 100,
                isCompleted: true,
                isDownloadable: true,
              ),
              onTap: () {},
              onDownload: () => downloadTapped = true,
            ),
            CourseVideoTile(
              key: notDownloadableVideoKey,
              video: const CourseVideoModel(
                id: 6,
                title: 'Lecture 6',
                durationSeconds: 900,
                isDownloadable: false,
              ),
              onTap: () {},
              onDownload: () {},
            ),
            CourseVideoTile(
              key: downloadedVideoKey,
              video: const CourseVideoModel(
                id: 5,
                title: 'Lecture 5',
                durationSeconds: 1200,
                watchedSeconds: 1200,
                progressPercentage: 100,
                isCompleted: true,
                isDownloadable: true,
              ),
              onTap: () {},
              onDownload: () {},
              isDownloaded: true,
              downloadStatusLabel: 'Downloaded',
            ),
            CourseFileTile(
              key: downloadableFileKey,
              file: const CourseFileModel(
                id: 8,
                title: 'Downloadable PDF',
                originalName: 'downloadable.pdf',
                extension: 'pdf',
                mimeType: 'application/pdf',
                sizeLabel: '2 MB',
                isDownloadable: true,
              ),
              onOpen: () => fileDownloadTapped = true,
            ),
            CourseFileTile(
              key: notDownloadableFileKey,
              file: const CourseFileModel(
                id: 9,
                title: 'Locked PDF',
                originalName: 'locked.pdf',
                extension: 'pdf',
                mimeType: 'application/pdf',
                sizeLabel: '3 MB',
                isDownloadable: false,
              ),
              onOpen: () {},
            ),
            CourseFileTile(
              key: downloadedFileKey,
              file: const CourseFileModel(
                id: 7,
                title: 'Handout',
                originalName: 'handout.pdf',
                extension: 'pdf',
                mimeType: 'application/pdf',
                sizeLabel: '1 MB',
                isDownloadable: true,
              ),
              onOpen: () => fileOpened = true,
              isDownloaded: true,
              statusLabel: 'Downloaded',
            ),
          ],
        ),
      ),
      textDirection: ui.TextDirection.ltr,
    );

    final notDownloadedVideo = find.byKey(notDownloadedVideoKey);
    final notDownloadableVideo = find.byKey(notDownloadableVideoKey);
    final downloadedVideo = find.byKey(downloadedVideoKey);
    final downloadableFile = find.byKey(downloadableFileKey);
    final notDownloadableFile = find.byKey(notDownloadableFileKey);
    final downloadedFile = find.byKey(downloadedFileKey);
    final videoDownloadAction = find.descendant(
      of: notDownloadedVideo,
      matching: find.byIcon(Icons.download_outlined),
    );
    final fileDownloadAction = find.descendant(
      of: downloadableFile,
      matching: find.byIcon(Icons.download_outlined),
    );

    expect(videoDownloadAction, findsOneWidget);
    expect(fileDownloadAction, findsOneWidget);
    expect(
      find.descendant(
        of: notDownloadableVideo,
        matching: find.byType(IconButton),
      ),
      findsNothing,
    );
    expect(
      find.descendant(
        of: notDownloadableFile,
        matching: find.byType(IconButton),
      ),
      findsNothing,
    );
    expect(
      find.descendant(of: downloadedVideo, matching: find.byType(IconButton)),
      findsNothing,
    );
    expect(
      find.descendant(of: downloadedFile, matching: find.byType(IconButton)),
      findsNothing,
    );

    await tester.tap(videoDownloadAction);
    await tester.pumpAndSettle();
    await tester.tap(fileDownloadAction);
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(of: downloadedFile, matching: find.text('Handout')),
    );
    await tester.pumpAndSettle();

    expect(downloadTapped, isTrue);
    expect(fileDownloadTapped, isTrue);
    expect(fileOpened, isTrue);
  });

  testWidgets('Video player controls can hide download action', (tester) async {
    await _pumpPlainWidget(
      tester,
      CourseVideoPlayerControls(
        lessonLabel: 'Lesson',
        title: 'Downloaded video',
        isPlaying: false,
        position: Duration.zero,
        duration: const Duration(minutes: 1),
        speedLabel: '1.0x',
        positionLabel: '00:00 / 01:00',
        onBack: () {},
        onReplay10: () {},
        onForward10: () {},
        onPlayPause: () {},
        onSeek: (_) {},
        onSpeed: () {},
        onDownload: () {},
        onRotate: () {},
        onFullscreen: () {},
        showDownloadAction: false,
      ),
      textDirection: ui.TextDirection.ltr,
    );

    expect(find.byIcon(Icons.download_outlined), findsNothing);
    expect(find.byIcon(Icons.settings_outlined), findsNothing);
    expect(find.byIcon(Icons.closed_caption_outlined), findsNothing);
  });

  testWidgets('Video player controls expose speed and keep back on right', (
    tester,
  ) async {
    var speedTapped = false;
    var downloadTapped = false;

    await _pumpPlainWidget(
      tester,
      CourseVideoPlayerControls(
        lessonLabel: 'Lesson',
        title: 'Streamed video',
        isPlaying: false,
        position: Duration.zero,
        duration: const Duration(minutes: 1),
        speedLabel: '1.0x',
        positionLabel: '00:00 / 01:00',
        onBack: () {},
        onReplay10: () {},
        onForward10: () {},
        onPlayPause: () {},
        onSeek: (_) {},
        onSpeed: () => speedTapped = true,
        onDownload: () => downloadTapped = true,
        onRotate: () {},
        onFullscreen: () {},
      ),
      textDirection: ui.TextDirection.ltr,
    );

    expect(find.byIcon(Icons.settings_outlined), findsNothing);
    expect(find.byIcon(Icons.closed_caption_outlined), findsNothing);
    expect(find.byIcon(Icons.download_outlined), findsOneWidget);

    final backCenter = tester.getCenter(find.byIcon(Icons.arrow_forward));
    expect(backCenter.dx, greaterThan(400));

    await tester.tap(find.text('1.0x'));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.download_outlined));
    await tester.pump();

    expect(speedTapped, isTrue);
    expect(downloadTapped, isTrue);
  });

  testWidgets('PlaybackSpeedSlider normalizes selectable speed values', (
    tester,
  ) async {
    final selected = <double>[];

    await _pumpPlainWidget(
      tester,
      PlaybackSpeedSlider(speed: 1, onChanged: selected.add),
      textDirection: ui.TextDirection.ltr,
    );

    final slider = tester.widget<Slider>(find.byType(Slider));
    slider.onChanged!(0.5);
    slider.onChanged!(1.12);
    slider.onChanged!(3.0);

    expect(selected, [0.5, 1.1, 3.0]);
    expect(formatPlaybackSpeed(0.5), '0.5x');
    expect(formatPlaybackSpeed(1.0), '1.0x');
    expect(formatPlaybackSpeed(1.25), '1.3x');
    expect(formatPlaybackSpeed(3.0), '3.0x');
    expect(playbackSpeedValues(), hasLength(26));
    expect(playbackSpeedValues().first, 0.5);
    expect(playbackSpeedValues().last, 3.0);
  });

  test('Course video aspect presets map to the requested fit and ratio', () {
    const viewport = Size(400, 800);

    expect(
      aspectRatioForCourseVideoMode(
        mode: CourseVideoAspectMode.original,
        sourceAspectRatio: 1.5,
        viewport: viewport,
      ),
      1.5,
    );
    expect(
      aspectRatioForCourseVideoMode(
        mode: CourseVideoAspectMode.square,
        sourceAspectRatio: 1.5,
        viewport: viewport,
      ),
      1,
    );
    expect(
      aspectRatioForCourseVideoMode(
        mode: CourseVideoAspectMode.portrait,
        sourceAspectRatio: 1.5,
        viewport: viewport,
      ),
      0.75,
    );
    expect(
      aspectRatioForCourseVideoMode(
        mode: CourseVideoAspectMode.landscape,
        sourceAspectRatio: 1.5,
        viewport: viewport,
      ),
      16 / 9,
    );
    expect(
      aspectRatioForCourseVideoMode(
        mode: CourseVideoAspectMode.fullScreen,
        sourceAspectRatio: 1.5,
        viewport: viewport,
      ),
      0.5,
    );
    expect(CourseVideoAspectMode.original.fit, BoxFit.contain);
    expect(CourseVideoAspectMode.square.fit, BoxFit.fill);
    expect(CourseVideoAspectMode.fullScreen.fit, BoxFit.cover);
  });

  testWidgets(
    'Video controls expose active aspect, zoom reset, and one orientation action',
    (tester) async {
      var resetTapped = false;
      var aspectTapped = false;
      var orientationTapped = false;

      await _pumpPlainWidget(
        tester,
        CourseVideoPlayerControls(
          lessonLabel: 'Lesson',
          title: 'Video',
          isPlaying: true,
          position: const Duration(seconds: 10),
          duration: const Duration(minutes: 1),
          speedLabel: '1.0x',
          positionLabel: '00:10 / 01:00',
          onBack: () {},
          onReplay10: () {},
          onForward10: () {},
          onPlayPause: () {},
          onSeek: (_) {},
          onSpeed: () {},
          onDownload: () {},
          onAspect: () => aspectTapped = true,
          onOrientation: () => orientationTapped = true,
          onResetZoom: () => resetTapped = true,
          aspectMode: CourseVideoAspectMode.landscape,
          aspectModeLabel: '16:9',
          zoomScale: 2.5,
        ),
        textDirection: ui.TextDirection.ltr,
      );

      expect(find.text('16:9'), findsOneWidget);
      expect(find.text('2.5x'), findsOneWidget);
      expect(find.byIcon(Icons.screen_rotation_outlined), findsOneWidget);

      await tester.tap(find.text('16:9'));
      await tester.tap(find.text('2.5x'));
      await tester.tap(find.byIcon(Icons.screen_rotation_outlined));
      await tester.pump();

      expect(aspectTapped, isTrue);
      expect(resetTapped, isTrue);
      expect(orientationTapped, isTrue);
    },
  );

  test('Course video player download action uses course download queue', () {
    final playerSource = File(
      'lib/features/courses/view/course_video_player_screen.dart',
    ).readAsStringSync();

    expect(playerSource, isNot(contains('GetVideoDownloadUrlParams')));
    expect(playerSource, contains('enqueueVideo('));
    expect(playerSource, contains('watchByMediaKeys({key})'));
    expect(playerSource, contains('_param.showDownloadAction'));
    expect(playerSource, contains('!_param.isLocal'));
    expect(playerSource, contains('deleteLocalFileOnDispose'));
    expect(playerSource, contains('DownloadStatus.completed'));
  });
}

Future<void> _pumpPhoneField(
  WidgetTester tester,
  TextEditingController controller,
) async {
  await _pumpLocalizedWidget(
    tester,
    Padding(
      padding: const EdgeInsets.all(16),
      child: AuthPhoneField(controller: controller),
    ),
    startLocale: const Locale('ar'),
    textDirection: ui.TextDirection.rtl,
  );
}

Future<void> _pumpLocalizedWidget(
  WidgetTester tester,
  Widget child, {
  required Locale startLocale,
  required ui.TextDirection textDirection,
}) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pumpAndSettle();
  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: startLocale,
      child: Builder(
        builder: (context) {
          return MaterialApp(
            theme: AppTheme.light,
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: Directionality(
              textDirection: textDirection,
              child: Scaffold(body: child),
            ),
          );
        },
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
}

Future<void> _pumpPlainWidget(
  WidgetTester tester,
  Widget child, {
  required ui.TextDirection textDirection,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: Directionality(
        textDirection: textDirection,
        child: Scaffold(body: child),
      ),
    ),
  );
  await tester.pump();
}
