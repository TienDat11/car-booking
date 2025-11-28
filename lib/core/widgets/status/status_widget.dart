// Flutter imports:
import 'package:carbooking/domain/enums/booking_status.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class StatusModel {
  final String title;
  final Color color;

  StatusModel({required this.title, required this.color});
}

class StatusWidget extends StatelessWidget {
  const StatusWidget({super.key, this.statusType});

  final TripStatus? statusType;
  StatusModel getStatus() {
    switch (statusType) {
      case TripStatus.progress:
        return StatusModel(
            title: 'Đang thực hiện', color: AppColor.accentAlert);
      case TripStatus.found:
        return StatusModel(
            title: 'Đã tìm được tài xế', color: AppColor.k0284C7);
      case TripStatus.looking:
        return StatusModel(
            title: 'Chờ Thực hiện', color: AppColor.accentAlert);
      case TripStatus.waiting:
        return StatusModel(title: 'Đang tìm tài xế', color: AppColor.orange500);
      case TripStatus.completed:
        return StatusModel(title: 'Hoàn thành', color: AppColor.accentSuccess);
      case TripStatus.canceled:
        return StatusModel(title: 'Đã huỷ', color: AppColor.neutral400);
      case TripStatus.coming:
        return StatusModel(title: 'Tài xế đã đến', color: AppColor.blue500);

      case null:
        return StatusModel(title: 'Đang đón khách', color: AppColor.blue500);
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = getStatus();
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: AppSizes.width.w12, vertical: AppSizes.height.h2),
      decoration: BoxDecoration(
          color: status.color,
          borderRadius: BorderRadius.circular(AppSizes.square.r99)),
      child: CustomText(status.title, style: AppStyle.heading15SemiBoldWhite),
    );
  }
}
