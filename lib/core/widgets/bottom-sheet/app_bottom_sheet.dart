// Flutter imports:
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/widgets/bottom-sheet/custom_bottom_sheet.dart';

class AppBottomSheet {
  /// Hiển thị bottom sheet thông thường
  static Future<void> show(
    BuildContext context, {
    required Widget child,
    bool enableDrag = false,
    Color? barrierColor,
  }) {
    if (ModalRoute.of(context)?.isCurrent != true) {
      Navigator.of(context).pop();
    }

    return showModalBottomSheet(
      context: context,
      isDismissible: false, // Chặn bấm ra ngoài
      enableDrag: enableDrag, // Cho phép/Chặn kéo xuống
      isScrollControlled: true,
      barrierColor: barrierColor ?? AppColor.black.withOpacity(0.5),
      builder: (context) {
        return CustomBottomSheet(child: child);
      },
    );
  }

  static Future<void> showFullScreen(
    BuildContext context, {
    required Widget child,
    Color? barrierColor,
    bool useRootNavigator = true,
  }) {
    if (ModalRoute.of(context)?.isCurrent != true) {
      Navigator.of(context).pop();
    }

    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false, // Chặn bấm ra ngoài
      enableDrag: false, // Chặn kéo xuống
      useSafeArea: true,
      useRootNavigator: useRootNavigator,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      barrierColor: barrierColor ?? AppColor.black.withOpacity(0.5),
      builder: (context) {
        // tam thoi
        // return child;
        // ✅ Thêm nút back trên màn full screen luôn
        return SafeArea(
          child: Stack(
            children: [
              child,
              Positioned(
                top: 16,
                left: 12,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
