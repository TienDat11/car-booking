import 'dart:ui';
import 'package:carbooking/core/constants/app_color.dart';

enum AccountStatus {
  ACTIVE("Đang hoạt động", "active", AppColor.green50, AppColor.green600),
  EXPIRED("Chưa gia hạn", "subscription_expired", AppColor.orange100,
      AppColor.orange500),
  SUSPENDED("Khoá hoạt động", "locked", AppColor.red100, AppColor.red500),
  ERROR("Lỗi", "error", AppColor.neutral100, AppColor.accentAlert);

  const AccountStatus(
    this.title,
    this.value,
    this.backgroundColor,
    this.textColor,
  );

  final String title;
  final String value;
  final Color? backgroundColor;
  final Color? textColor;

  static AccountStatus fromValue(String? value) {
    return AccountStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => AccountStatus.ERROR,
    );
  }
}
