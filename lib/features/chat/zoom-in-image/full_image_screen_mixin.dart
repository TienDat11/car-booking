part of 'full_image_screen.dart';

mixin FullImageScreenMixin<T extends StatefulWidget> on State<T> {
  bool showAppBar = true;
  Timer? _hideTimer;

  void startHideTimer(VoidCallback onHide) {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          showAppBar = false;
        });
        onHide();
      }
    });
  }

  void toggleAppBar(VoidCallback onShow) {
    setState(() {
      showAppBar = !showAppBar;
    });
    if (showAppBar) {
      startHideTimer(onShow);
    }
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    super.dispose();
  }
}