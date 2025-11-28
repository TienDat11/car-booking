// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class DriverInfo extends StatelessWidget {
  final String name;
  final String role;
  final String plateNumber;
  final String carInfo;

  const DriverInfo({
    super.key,
    required this.name,
    required this.role,
    required this.plateNumber,
    required this.carInfo,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomIcon(path: AppSvgs.driverIcSvg, size: AppSizes.square.r64),
        SizedBox(width: AppSizes.width.w12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(name, style: AppStyle.heading15SemiBoldTextPrimary),
              SizedBox(height: AppSizes.height.h4),
              CustomText(role, style: AppStyle.body14RegularTextSecondary),
            ],
          ),
        ),
        SizedBox(width: AppSizes.width.w12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            CustomText(plateNumber, style: AppStyle.heading20BoldTextPrimary),
            SizedBox(height: AppSizes.height.h4),
            CustomText(carInfo, style: AppStyle.body14RegularPrimary2),
          ],
        ),
      ],
    );
  }
}
