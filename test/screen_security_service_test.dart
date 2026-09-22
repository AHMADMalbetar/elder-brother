import 'package:elder_brother/core/network/network_log_interceptor.dart';
import 'package:elder_brother/core/security/screen_security_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('screen protection is reference counted and restored', () async {
    const channel = MethodChannel('test/screen_security');
    final calls = <String>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call.method);
          if (call.method == 'isScreenCaptured') return false;
          return null;
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null),
    );

    final service = ScreenSecurityService.forTesting(channel);
    final first = Object();
    final second = Object();
    await service.acquire(first);
    await service.acquire(second);
    await service.release(first);
    await service.release(second);

    expect(calls, [
      'isScreenCaptured',
      'enableSecureScreen',
      'disableSecureScreen',
    ]);
    expect(service.hasActiveProtection, isFalse);
  });

  test('network diagnostics redact credentials and private URLs', () {
    final interceptor = NetworkLogInterceptor(log: (_) {});
    final options = RequestOptions(
      baseUrl: 'https://example.test',
      path: '/api/action',
      method: 'POST',
      queryParameters: const {'access_token': 'query-secret'},
      data: const {
        'password': 'password-secret',
        'stream_url': 'https://private.test/file?signature=url-secret',
      },
    );
    final requestLog = interceptor.formatRequest(options);
    final responseLog = interceptor.formatResponse(
      Response(
        requestOptions: options,
        data: const {
          'token': 'response-secret',
          'items': ['https://private.test/file'],
        },
      ),
    );

    expect(requestLog, isNot(contains('query-secret')));
    expect(requestLog, isNot(contains('password-secret')));
    expect(requestLog, isNot(contains('url-secret')));
    expect(responseLog, isNot(contains('response-secret')));
    expect(responseLog, isNot(contains('private.test')));
  });
}
