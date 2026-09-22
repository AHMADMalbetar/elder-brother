import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:elder_brother/core/app_icon/app_icon_cubit.dart';
import 'package:elder_brother/core/app_icon/app_icon_option.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('catalog always contains a valid default icon', () {
    expect(AppIconCatalog.options, contains(AppIconCatalog.defaultIcon));
    expect(AppIconCatalog.options, hasLength(3));
    expect(
      AppIconCatalog.options.map((option) => option.id),
      containsAll(<String>['default', 'day', 'night']),
    );
    expect(AppIconCatalog.byId('unknown'), isNull);
    expect(AppIconCatalog.byId('default')?.isDefault, isTrue);
    expect(AppIconCatalog.byNativeId('AppIconDay')?.id, 'day');
    expect(AppIconCatalog.byNativeId('IconNightAlias')?.id, 'night');
  });

  test('all catalog previews are bundled as Flutter assets', () async {
    for (final option in AppIconCatalog.options) {
      await rootBundle.load(option.previewAsset);
    }
  });

  test('icon cubit persists a native selection only after success', () async {
    final service = _FakeAppIconService();
    final cubit = AppIconCubit(service);
    addTearDown(cubit.close);

    await cubit.load();
    expect(cubit.state.supported, isTrue);
    expect(cubit.state.selected.id, 'default');

    const alternate = AppIconOption(
      id: 'test-alternate',
      labelKey: 'profile.app_icon_focus',
      previewAsset: 'assets/app_icons/previews/focus.png',
    );
    final applied = await cubit.select(alternate);
    expect(applied, isTrue);
    expect(service.setCalls, 1);
    expect(cubit.state.selected.id, 'test-alternate');
    expect(cubit.state.failed, isFalse);
  });

  test('failed native switch keeps the previous selection', () async {
    final service = _FakeAppIconService()..shouldApply = false;
    final cubit = AppIconCubit(service);
    addTearDown(cubit.close);
    await cubit.load();

    const alternate = AppIconOption(
      id: 'test-alternate',
      labelKey: 'profile.app_icon_focus',
      previewAsset: 'assets/app_icons/previews/focus.png',
    );
    expect(await cubit.select(alternate), isFalse);
    expect(cubit.state.selected.id, 'default');
    expect(cubit.state.failed, isTrue);
  });
}

class _FakeAppIconService extends AppIconService {
  int setCalls = 0;
  bool shouldApply = true;

  @override
  Future<bool> isSupported() async => true;

  @override
  Future<AppIconOption> loadCurrent() async => AppIconCatalog.defaultIcon;

  @override
  Future<bool> setIcon(AppIconOption option) async {
    setCalls++;
    return shouldApply;
  }
}
