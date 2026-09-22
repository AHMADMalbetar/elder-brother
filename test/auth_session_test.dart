import 'package:common_package/common_package.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:elder_brother/features/auth/domain/auth_session.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await SharedPreferencesHelper.init();
  });

  test('last known account status is tied to the current token', () async {
    await AuthSession.saveToken('first-token');
    await AuthSession.saveLastKnownAccountStatus('approved');
    expect(AuthSession.lastKnownAccountStatus, 'approved');

    await AuthSession.saveToken('second-token');
    expect(AuthSession.lastKnownAccountStatus, isNull);
  });

  test('clearing the session removes the offline verification state', () async {
    await AuthSession.saveToken('token');
    await AuthSession.saveLastKnownAccountStatus('pending');
    await AuthSession.clearSession();

    expect(AuthSession.hasToken, isFalse);
    expect(AuthSession.lastKnownAccountStatus, isNull);
  });
}
