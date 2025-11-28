// domain/enums/enum.dart
import 'package:flutter/material.dart';
import 'package:carbooking/core/constants/app_style.dart';

/// Trạng thái vòng đời của một cuốc xe
enum TripStatus {
  waiting("waiting", "Đang tìm tài xế", 0),
  looking("looking", "Chờ thực hiện", 0),
  found("found", "Đã tìm thấy tài xế", 0),
  coming("coming", "Tài xế đang đến", 0),
  progress("progress", "Đang chở khách", 0),
  completed("completed", "Hoàn thành", 1),
  canceled("canceled", "Đã hủy", 1);

  final String value;
  final String title;
  final int priority;

  const TripStatus(this.value, this.title, this.priority);

  static TripStatus fromValue(String? value) {
    return TripStatus.values.firstWhere(
      (s) => s.value == value, // để nhận cả lowercase khi parse
      orElse: () => TripStatus.waiting,
    );
  }

  // tiện cho (de)serialize JSON
  String toJson() => value;
  static TripStatus fromJson(String value) => fromValue(value);
}

extension TripStatusExt on TripStatus {
  String get displayText => title;

  TextStyle get displayStyle {
    switch (this) {
      case TripStatus.canceled:
        return AppStyle.body12RegularItalicSecondary;
      case TripStatus.looking:
        return AppStyle.body12SemiboldItalicOrange;
      case TripStatus.found:
        return AppStyle.body12SemiboldItalicOrange;
      case TripStatus.waiting:
      case TripStatus.coming:
      case TripStatus.progress:
        return AppStyle.body12SemiboldItalicOrange;
      case TripStatus.completed:
        return AppStyle.heading16SemiBoldPrimary;
      default:
        return AppStyle.body12RegularPrimary;
    }
  }
}
