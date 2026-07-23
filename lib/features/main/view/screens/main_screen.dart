import 'package:common_package/common_package.dart';
import 'package:flutter/material.dart';

import '../../../home/view/home_screen.dart';
import '../../../qr_scanner/view/qr_scanner_tab_screen.dart';
import '../../navigation/main_tab_navigation.dart';
import '../widgets/keep_alive_tab.dart';
import '../widgets/main_bottom_nav_bar.dart';
import 'downloads_tab_screen.dart';
import 'my_courses_tab_screen.dart';
import 'profile_tab_screen.dart';

@AutoRoutePage(path: '/main')
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  late final MainTabNavigation _tabNavigation;
  late final TabController _tabController;
  var _didReadRouteArgs = false;

  @override
  void initState() {
    super.initState();
    _tabNavigation = MainTabNavigation.instance;
    _tabNavigation.configureInitialState(index: _tabNavigation.currentIndex);
    _tabController = _tabNavigation.createController(vsync: this);
    _tabNavigation.attachController(_tabController);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_didReadRouteArgs) return;
    _didReadRouteArgs = true;

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is MainScreenParam) {
      _tabNavigation.configureInitialState(index: args.returnedPageIndex);
      if (_tabController.index != args.returnedPageIndex) {
        _tabController.index = args.returnedPageIndex;
      }
    }
  }

  @override
  void dispose() {
    _tabNavigation.detachController(_tabController);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TabBarView(
        controller: _tabController,
        physics: const NeverScrollableScrollPhysics(),
        children: const [
          KeepAliveTab(child: HomeScreen()),
          KeepAliveTab(child: MyCoursesTabScreen()),
          KeepAliveTab(child: DownloadsTabScreen()),
          // No KeepAlive: remount so mobile_scanner can auto-start cleanly.
          QrScannerTabScreen(),
          KeepAliveTab(child: ProfileTabScreen()),
        ],
      ),
      bottomNavigationBar: MainBottomNavBar(
        controller: _tabController,
        onItemSelected: (index) => _tabNavigation.jumpToTab(index),
      ),
    );
  }
}

class MainScreenParam {
  final int returnedPageIndex;

  MainScreenParam({required this.returnedPageIndex});
}
