import 'dart:async';

import 'package:elder_brother/core/security/device_security_service.dart';
import 'package:elder_brother/core/security/duplicate_request_guard.dart';
import 'package:elder_brother/core/security/security_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DuplicateRequestIdentity', () {
    test('normalizes map order and distinguishes resource IDs', () {
      final first = DuplicateRequestIdentity.build(
        method: 'post',
        path: '/course/123/action',
        parameters: const {'b': 2, 'a': 1},
        body: const {
          'nested': {'y': true, 'x': false},
        },
      );
      final reordered = DuplicateRequestIdentity.build(
        method: 'POST',
        path: '/course/123/action',
        parameters: const {'a': 1, 'b': 2},
        body: const {
          'nested': {'x': false, 'y': true},
        },
      );
      final otherResource = DuplicateRequestIdentity.build(
        method: 'POST',
        path: '/course/124/action',
        parameters: const {'a': 1, 'b': 2},
        body: const {
          'nested': {'x': false, 'y': true},
        },
      );

      expect(first, reordered);
      expect(first, isNot(otherResource));
    });
  });

  group('DuplicateRequestGuard', () {
    test(
      'coalesces in-flight and successful requests for four seconds',
      () async {
        var now = DateTime.utc(2026, 8, 17);
        final guard = DuplicateRequestGuard(now: () => now);
        final completer = Completer<int>();
        var calls = 0;

        Future<int> operation() {
          calls++;
          return completer.future;
        }

        final first = guard.run(requestKey: 'A', operation: operation);
        final simultaneous = guard.run(requestKey: 'A', operation: operation);
        expect(calls, 1);
        completer.complete(7);
        expect(await first, 7);
        expect(await simultaneous, 7);

        now = now.add(const Duration(seconds: 3, milliseconds: 999));
        expect(
          await guard.run(
            requestKey: 'A',
            operation: () async {
              calls++;
              return 8;
            },
          ),
          7,
        );
        expect(calls, 1);

        now = now.add(const Duration(milliseconds: 1));
        expect(
          await guard.run(
            requestKey: 'A',
            operation: () async {
              calls++;
              return 8;
            },
          ),
          8,
        );
        expect(calls, 2);
      },
    );

    test(
      'allows different logical requests and immediate retry after failure',
      () async {
        final guard = DuplicateRequestGuard();
        var calls = 0;

        await expectLater(
          guard.run<int>(
            requestKey: 'A',
            operation: () async {
              calls++;
              throw StateError('network');
            },
          ),
          throwsStateError,
        );
        expect(
          await guard.run(
            requestKey: 'A',
            operation: () async {
              calls++;
              return 1;
            },
          ),
          1,
        );
        expect(
          await guard.run(
            requestKey: 'B',
            operation: () async {
              calls++;
              return 2;
            },
          ),
          2,
        );
        expect(calls, 3);
      },
    );

    test('prunes completed history and caps retained request keys', () async {
      var now = DateTime.utc(2026, 8, 17);
      final guard = DuplicateRequestGuard(
        now: () => now,
        retention: const Duration(seconds: 10),
        maxEntries: 3,
      );

      for (var index = 0; index < 4; index++) {
        await guard.run(requestKey: '$index', operation: () async => index);
      }
      expect(guard.cacheSize, lessThanOrEqualTo(3));

      now = now.add(const Duration(seconds: 10));
      await guard.run(requestKey: 'fresh', operation: () async => 5);
      expect(guard.cacheSize, 1);
    });
  });

  test(
    'request policy excludes infrastructure, progress, GET, and transfers',
    () {
      expect(
        DuplicateRequestPolicy.shouldGuard(
          method: 'POST',
          path: '/api/v1/courses/1/complete',
          body: const {},
        ),
        isTrue,
      );
      expect(
        DuplicateRequestPolicy.shouldGuard(
          method: 'PUT',
          path: '/api/v1/videos/1/progress',
          body: const {},
        ),
        isFalse,
      );
      expect(
        DuplicateRequestPolicy.shouldGuard(
          method: 'POST',
          path: '/api/v1/offline-downloads/abc/refresh',
          body: const {},
        ),
        isFalse,
      );
      expect(
        DuplicateRequestPolicy.shouldGuard(
          method: 'GET',
          path: '/api/v1/courses',
        ),
        isFalse,
      );
    },
  );

  test(
    'production policy blocks compromise signals but permits development',
    () {
      const releaseCompromised = DeviceSecurityStatus(
        isRooted: true,
        isJailbroken: false,
        isEmulator: false,
        isDebugBuild: false,
        isReleaseBuild: true,
        assessmentAvailable: true,
      );
      const debugEmulator = DeviceSecurityStatus(
        isRooted: false,
        isJailbroken: false,
        isEmulator: true,
        isDebugBuild: true,
        isReleaseBuild: false,
        assessmentAvailable: true,
      );

      expect(
        SecurityPolicy.allowsProtectedContent(releaseCompromised),
        isFalse,
      );
      expect(SecurityPolicy.allowsProtectedContent(debugEmulator), isTrue);
    },
  );
}
