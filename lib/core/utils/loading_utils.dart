import 'package:flutter/material.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/utils/log_utils.dart';

class LoadingUtils {
  static OverlayEntry? _overlayEntry;
  static bool _isShowing = false;

  static void show(BuildContext context) {
    LogUtils.methodIn();

    if (_isShowing) return; // CHẶN HIỂN THỊ LẶP
    _isShowing = true;

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Container(
          color: AppColor.black.withOpacity(0.65),
          alignment: Alignment.center,
          child: CircularProgressIndicator(color: AppColor.primary),
        );
      },
    );

    Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);
  }

  static void hide() {
    if (!_isShowing) return;
    _isShowing = false;

    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  // 🚀 Dùng để clear mọi loading đang bị kẹt
  static void hideAll() {
    _isShowing = false;
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}
