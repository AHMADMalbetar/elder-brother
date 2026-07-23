import 'package:flutter/material.dart';

class MainTabNavigation {
  MainTabNavigation._();

  static final MainTabNavigation instance = MainTabNavigation._();
  static const int tabCount = 5;

  TabController? _controller;
  int _initialIndex = 0;

  int get initialIndex => _initialIndex;

  int get currentIndex => _controller?.index ?? _initialIndex;

  TabController? get controller => _controller;

  static const int qrTabIndex = 3;

  bool get isQrTabSelected => currentIndex == qrTabIndex;

  void configureInitialState({required int index}) {
    _initialIndex = _sanitizeIndex(index);
  }

  TabController createController({required TickerProvider vsync}) {
    return TabController(
      length: tabCount,
      vsync: vsync,
      initialIndex: _initialIndex,
    );
  }

  void attachController(TabController controller) {
    _controller = controller;
    if (controller.index != _initialIndex) {
      controller.index = _initialIndex;
    }
  }

  void detachController(TabController controller) {
    if (identical(_controller, controller)) {
      _controller = null;
    }
  }

  bool jumpToTab(int index) {
    _initialIndex = _sanitizeIndex(index);
    final controller = _controller;
    if (controller == null) return false;
    if (controller.index == _initialIndex) return true;
    controller.animateTo(_initialIndex);
    return true;
  }

  int _sanitizeIndex(int index) {
    return index.clamp(0, tabCount - 1);
  }
}
