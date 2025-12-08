import 'package:auto_route/auto_route.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:carbooking/features/common/notification/widgets/notification_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class ToastUtils {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static bool _isShowingErrorDialog = false;
  static bool _isShowingSuccessDialog = false;
  static bool _isShowingCancelDialog = false;
  static bool _isShowingAvailableTripsDialog = false;
  static bool _isShowingTripTakenDialog = false;

  /// Hiển thị dialog/toast lỗi
  static void showError(Object error, {void Function()? onPressed}) {
    final ctx = navigatorKey.currentContext;
    final message = error is AppException ? error.message : error.toString();

    if (ctx == null) {
      Fluttertoast.showToast(msg: message);
      return;
    }

    if (_isShowingErrorDialog) return;

    _isShowingErrorDialog = true;
    AppDialog.showError(ctx, messageError: message, onPressed: onPressed)
        .then((_) {
      _isShowingErrorDialog = false;
    });
  }

  /// Hiển thị dialog/toast thành công
  static void showSuccess(String message) {
    final ctx = navigatorKey.currentContext;

    if (ctx == null) {
      Fluttertoast.showToast(msg: message, backgroundColor: Colors.green);
      return;
    }

    if (_isShowingSuccessDialog) return;

    _isShowingSuccessDialog = true;
    AppDialog.showSuccess(ctx, message: message).then((_) {
      _isShowingSuccessDialog = false;
    });
  }

  /// Hiển thị dialog hủy chuyến
  static void showCancelTripDialog(
      {BuildContext? context, List<String>? contentsText}) {
    final ctx = context ?? navigatorKey.currentContext;

    if (ctx == null) {
      Fluttertoast.showToast(
        msg: 'Yêu cầu hủy chuyến đã được xử lý thành công.',
        backgroundColor: Colors.orange,
      );
      return;
    }

    if (_isShowingCancelDialog) return;

    _isShowingCancelDialog = true;
    AppDialog.show(
      ctx,
      iconPath: AppSvgs.closeSquareSvg,
      barrierDismissible: false,
      title: 'Đã huỷ chuyến!',
      contentsText: contentsText ??
          [
            'Yêu cầu hủy chuyến đã được xử lý thành công. Bạn sẽ không nhận được điểm thưởng từ chuyến đi này.'
          ],
      actions: [
        CustomButton(
          text: 'Trở về trang chủ',
          onPressed: () {
            ctx.router.popUntilRoot();
          },
        ),
      ],
    ).then((_) {
      _isShowingCancelDialog = false;
    });
  }

  static void showTopNotification(
      {required String title,
      required String subTitle,
      required String icon,
      Color? iconColor,
      void Function()? onTap,
      int durationSeconds = 3,
      String? type}) {
    final ctx = navigatorKey.currentState?.overlay;
    if (ctx == null) return;

    showTopSnackBar(
      ctx,
      onTap: onTap,
      Material(
          child: NotificationItemWidget(
        title: title,
        subTitle: subTitle,
        icon: icon,
        isRead: true,
        iconColor: iconColor,
      )),
      displayDuration: Duration(seconds: durationSeconds),
    );
  }

  //Show list trip deposit
  /// Hiển thị dialog thông báo cuốc xe đặt trước
  static void showAvailableTripsDialog(
      {BuildContext? context, int? tripCount}) {
    final ctx = context ?? navigatorKey.currentContext;

    if (ctx == null) {
      Fluttertoast.showToast(
        msg: 'Hệ thống đang có $tripCount cuốc xe đặt trước bạn có thể nhận.',
        backgroundColor: Colors.blue,
      );
      return;
    }

    // Biến để kiểm tra xem dialog này đang hiển thị hay không

    if (_isShowingAvailableTripsDialog) return;

    _isShowingAvailableTripsDialog = true;
    AppDialog.show(
      ctx,
      barrierDismissible: false,
      iconPath: AppSvgs.mdiCarConnectedIcSvg,
      title: '$tripCount cuốc xe đặt trước có thể nhận',
      contentsText: [
        'Hệ thống đang có $tripCount cuốc xe đặt trước bạn có thể nhận. Bấm vào đây để xem danh sách đầy đủ.'
      ],
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment
              .spaceBetween, // Đảm bảo khoảng cách giữa các nút
          children: [
            Expanded(
              flex: 104,
              child: CustomOutlinedButton(
                text: 'Đóng',
                onPressed: () {
                  ctx.router.pop();
                },
              ),
            ),
            SizedBox(width: 16), // Khoảng cách 16px như yêu cầu
            Expanded(
              flex: 206,
              child: CustomButton(
                text: 'Xem danh sách',
                onPressed: () {
                  ctx.router.push(AvailableDepositTripRoute());
                },
              ),
            ),
          ],
        ),
      ],
    ).then((_) {
      _isShowingAvailableTripsDialog = false;
    });
  }

  /// Hiển thị thông báo chuyến đi đã được nhận bởi tài xế khác
  static void showTripTakenByOther({BuildContext? context}) {
    final ctx = context ?? navigatorKey.currentContext;

    if (ctx == null) {
      Fluttertoast.showToast(
        msg: 'Chuyến đi đã được nhận bởi tài xế khác',
        backgroundColor: Colors.orange,
      );
      return;
    }

    if (_isShowingTripTakenDialog) return;

    _isShowingTripTakenDialog = true;
    AppDialog.show(
      ctx,
      iconPath: AppSvgs.infoCircle,
      barrierDismissible: true,
      title: 'Thông báo',
      contentsText: [
        'Chuyến đi này đã được nhận bởi tài xế khác. Bạn có thể tiếp tục nhận các chuyến đi mới.'
      ],
      actions: [
        CustomButton(
          text: 'Đã hiểu',
          onPressed: () {
            ctx.router.pop();
          },
        ),
      ],
    ).then((_) {
      _isShowingTripTakenDialog = false;
    });
  }
}
