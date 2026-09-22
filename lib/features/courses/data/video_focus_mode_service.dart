import '../../../core/theme/focus_mode_coordinator.dart';

class VideoFocusModeService {
  bool _active = false;

  Future<void> enter() async {
    if (_active) return;
    _active = true;
    await FocusModeCoordinator.instance.acquire(FocusModeReason.videoPlayback);
  }

  Future<void> exit() async {
    if (!_active) return;
    _active = false;
    await FocusModeCoordinator.instance.release(FocusModeReason.videoPlayback);
  }
}
