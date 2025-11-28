import 'dart:ui';
import 'package:carbooking/core/constants/app_color.dart';

enum TransactionStatus {
  COMPLETED(
    "Hoàn thành",
    "completed",
    AppColor.green50,
    AppColor.green600,
  ),
  UNPROCESSED(
    "Chưa xử lý",
    "unprocessed",
    AppColor.neutral100,
    AppColor.neutral400,
  ),
  CANCELED(
    "Đã hủy",
    "canceled",
    AppColor.red100,
    AppColor.red500,
  ),
  REJECTED(
    "Bị từ chối",
    "rejected",
    AppColor.orange100,
    AppColor.orange500,
  ),
  PROGRESS(
    "Đang xử lý",
    "progress",
    AppColor.blue100,
    AppColor.blue500,
  );

  const TransactionStatus(
    this.title,
    this.value,
    this.textColor,
    this.backgroundColor,
  );

  final String title;
  final String value;
  final Color? backgroundColor;
  final Color? textColor;

  static TransactionStatus fromValue(String? value) {
    return TransactionStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => TransactionStatus.UNPROCESSED, // fallback mặc định
    );
  }
}
