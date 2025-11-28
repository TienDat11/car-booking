// Flutter imports:
import 'package:carbooking/core/widgets/common/custom_timer_badge.dart';
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_shadow.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';

class AppDialog {
  /// Dialog xác nhận (nổi trên bottom sheet khi useRootNavigator = true).
  static Future<void> showConfirm(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Xác nhận',
    String cancelText = 'Hủy',
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    bool barrierDismissible = false,
    bool useRootNavigator = true,
  }) {
    return show(
      context,
      iconPath: AppSvgs.notificationIcSvg,
      title: title,
      contentsText: [message],
      useRootNavigator: useRootNavigator,
      barrierDismissible: barrierDismissible,
      actionsBuilder: (dialogCtx) => [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: CustomOutlinedButton(
                text: cancelText,
                borderColor: AppColor.accentAlert,
                backgroundColor: AppColor.white,
                foregroundColor: AppColor.accentAlert,
                onPressed: () {
                  // chỉ đóng dialog hiện tại
                  Navigator.of(dialogCtx, rootNavigator: useRootNavigator)
                      .pop(false);
                  onCancel?.call();
                },
              ),
            ),
            SizedBox(width: AppSizes.width.w16),
            Expanded(
              child: CustomOutlinedButton(
                text: confirmText,
                backgroundColor: AppColor.accentAlert,
                foregroundColor: AppColor.white,
                onPressed: () {
                  // chỉ đóng dialog hiện tại
                  Navigator.of(dialogCtx, rootNavigator: useRootNavigator)
                      .pop(true);
                  onConfirm?.call();
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Dialog lỗi đơn giản.
  static Future<void> showError(BuildContext context,
      {required String messageError,
      bool useRootNavigator = true,
      void Function()? onPressed}) {
    return show(
      context,
      iconPath: AppSvgs.closeSquareSvg,
      title: 'Lỗi',
      useRootNavigator: useRootNavigator,
      contentWidget: CustomText(
        textAlign: TextAlign.center,
        messageError,
        style: AppStyle.body15RegularTextPrimary,
      ),
      actionsBuilder: (dialogCtx) => [
        CustomOutlinedButton(
          text: 'OK',
          foregroundColor: AppColor.accentAlert,
          onPressed: onPressed ??
              () {
                Navigator.of(dialogCtx, rootNavigator: useRootNavigator).pop();
              },
        ),
      ],
    );
  }

  /// Dialog chung (tùy biến nội dung, actions).
  ///
  /// - `useRootNavigator = true` để dialog luôn nổi trên các overlay khác (ví dụ bottom sheet).
  /// - Dùng `actionsBuilder` để có được `dialogCtx` chuẩn, pop đúng DialogRoute.
  static Future<void> show(BuildContext context,
      {String? title,
      List<String>? contentsText,
      TextAlign? contentTextAlign,
      String? iconPath,
      Widget? contentWidget,
      List<Widget>? actions,
      Color? iconColor,
      bool barrierDismissible = true,
      bool useRootNavigator = true,
      bool showCloseButton = false,
      List<Widget> Function(BuildContext dialogContext)? actionsBuilder,
      Duration? timeWarning,
      void Function()? onTimerEnd}) {
    return showDialog<void>(
      context: context,
      useRootNavigator: useRootNavigator,
      barrierColor: AppColor.black.withOpacity(0.5),
      barrierDismissible: barrierDismissible,
      builder: (dialogCtx) {
        final builtActions =
            actionsBuilder != null ? actionsBuilder(dialogCtx) : actions;
        return Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: AppSizes.width.w16),
              child: Stack(
                children: [
                  _buildDialogBody(
                    iconPath,
                    title,
                    contentsText,
                    contentTextAlign,
                    contentWidget,
                    builtActions,
                    iconColor,
                    timeWarning,
                    onTimerEnd,
                  ),
                  if (showCloseButton)
                    _buildCloseButton(dialogCtx, useRootNavigator),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ──────────────────────────── private helpers ────────────────────────────

  static Widget _buildCloseButton(
      BuildContext dialogCtx, bool useRootNavigator) {
    return Positioned(
      top: AppSizes.square.r16,
      right: AppSizes.square.r16,
      child: InkWell(
        onTap: () =>
            Navigator.of(dialogCtx, rootNavigator: useRootNavigator).pop(),
        child: CustomIcon(path: AppSvgs.closeSvg, size: AppSizes.square.r24),
      ),
    );
  }

  static Container _buildDialogBody(
      String? iconPath,
      String? title,
      List<String>? contentsText,
      TextAlign? contentTextAlign,
      Widget? contentWidget,
      List<Widget>? actions,
      Color? iconColor,
      Duration? timeWarning,
      void Function()? onTimerEnd) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.width.w16,
        vertical: AppSizes.height.h24,
      ),
      decoration: BoxDecoration(
        color: AppColor.surfaceWhite,
        borderRadius: BorderRadius.circular(AppSizes.square.r16),
        boxShadow: [AppShadow.medium],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (timeWarning != null) ...[
            CustomTimerBadge(
              initialDuration: timeWarning,
              onTimerEnd: onTimerEnd,
            ),
            SizedBox(
              height: AppSizes.height.h16,
            )
          ],
          if (iconPath != null) ...[
            CustomIcon(
              path: iconPath,
              size: AppSizes.square.r48,
              color: iconColor,
            ),
            SizedBox(height: AppSizes.height.h16),
          ],
          if (title != null) ...[
            CustomText(
              title,
              style: AppStyle.heading20BoldTextPrimary,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSizes.height.h8),
          ],
          if (contentsText != null) ...[
            ...contentsText.map(
              (content) => CustomText(
                content,
                style: AppStyle.body15RegularTextPrimary,
                textAlign: contentTextAlign ?? TextAlign.center,
              ),
            ),
            SizedBox(height: AppSizes.height.h16),
          ],
          if (contentWidget != null) contentWidget,
          if (actions != null) ...[
            SizedBox(height: AppSizes.height.h16),
            ...actions,
          ],
        ],
      ),
    );
  }

  // Alias giữ tương thích với code cũ (nếu nơi khác gọi).
  static Future<void> showErrorDialog(BuildContext context, String message) {
    return showError(context, messageError: message);
  }

  /// Dialog thông báo thành công.
  static Future<void> showSuccess(
    BuildContext context, {
    required String message,
    bool useRootNavigator = true,
  }) {
    return show(
      context,
      iconPath:
          AppSvgs.tickSquareSuccess, // ✅ icon success (bạn có thể thay đổi)
      title: 'Thành công',
      useRootNavigator: useRootNavigator,
      contentWidget: CustomText(
        textAlign: TextAlign.center,
        message,
        style: AppStyle.body15RegularTextPrimary.copyWith(
          color: AppColor.primary, // màu xanh lá cho thông điệp thành công
        ),
      ),
      actionsBuilder: (dialogCtx) => [
        CustomOutlinedButton(
          text: 'OK',
          foregroundColor: AppColor.primary,
          onPressed: () {
            Navigator.of(dialogCtx, rootNavigator: useRootNavigator).pop();
          },
        ),
      ],
    );
  }
}
