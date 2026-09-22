import 'package:elder_brother/features/main/navigation/main_tab_navigation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('main navigation exposes the six tabs in the new order', () {
    expect(MainTabNavigation.tabCount, 6);
    expect(MainTabNavigation.studySpaceTabIndex, 2);
    expect(MainTabNavigation.downloadsTabIndex, 3);
    expect(MainTabNavigation.qrTabIndex, 4);
    expect(MainTabNavigation.profileTabIndex, 5);
  });
}
