import 'dart:async';

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/security/sensitive_content_guard.dart';
import '../../../home/view/home_screen.dart';
import '../../../qr_scanner/view/qr_scanner_tab_screen.dart';
import '../../../study_space/view/study_space_tab_screen.dart';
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
  var _exitDialogVisible = false;
  var _visibleTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabNavigation = MainTabNavigation.instance;
    _tabNavigation.configureInitialState(index: _tabNavigation.currentIndex);
    _tabController = _tabNavigation.createController(vsync: this);
    _tabNavigation.attachController(_tabController);
    _visibleTabIndex = _tabController.index;
    _tabController.addListener(_handleTabSelection);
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
    _tabController.removeListener(_handleTabSelection);
    _tabNavigation.detachController(_tabController);
    _tabController.dispose();
    super.dispose();
  }

  void _handleTabSelection() {
    if (_visibleTabIndex == _tabController.index) return;
    setState(() => _visibleTabIndex = _tabController.index);
  }

  Future<void> _handleSystemBack() async {
    if (_tabNavigation.currentIndex != 0) {
      _tabNavigation.jumpToTab(
        0,
        duration: AppMotion.duration(context, AppMotion.standard),
      );
      return;
    }
    if (_exitDialogVisible || !mounted) return;

    _exitDialogVisible = true;
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('main.exit_title'.tr()),
        content: Text('main.exit_message'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('main.exit_cancel'.tr()),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('main.exit_confirm'.tr()),
          ),
        ],
      ),
    );
    _exitDialogVisible = false;

    if (mounted && shouldExit == true) {
      await SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<void>(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) unawaited(_handleSystemBack());
      },
      child: Scaffold(
        body: TabBarView(
          controller: _tabController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            const KeepAliveTab(child: HomeScreen()),
            const KeepAliveTab(child: MyCoursesTabScreen()),
            KeepAliveTab(
              child: SensitiveContentGuard(
                active:
                    _visibleTabIndex == MainTabNavigation.studySpaceTabIndex,
                deferChildUntilReady: false,
                child: const StudySpaceTabScreen(),
              ),
            ),
            KeepAliveTab(
              child: SensitiveContentGuard(
                active: _visibleTabIndex == MainTabNavigation.downloadsTabIndex,
                deferChildUntilReady: false,
                child: const DownloadsTabScreen(),
              ),
            ),
            // No KeepAlive: remount so mobile_scanner can auto-start cleanly.
            const QrScannerTabScreen(),
            const KeepAliveTab(child: ProfileTabScreen()),
          ],
        ),
        bottomNavigationBar: MainBottomNavBar(
          controller: _tabController,
          onItemSelected: (index) => _tabNavigation.jumpToTab(
            index,
            duration: AppMotion.duration(context, AppMotion.standard),
          ),
        ),
      ),
    );
  }
}

class MainScreenParam {
  final int returnedPageIndex;

  MainScreenParam({required this.returnedPageIndex});
}
