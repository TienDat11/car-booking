// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';

class TripInfomationWidget extends StatelessWidget {
  const TripInfomationWidget({
    super.key,
    this.pickUpAddress,
    this.dropOffAddress, this.timeCreateAt,
  });

  final String? pickUpAddress;
  final String? dropOffAddress;
  final DateTime? timeCreateAt;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColor.primaryLight,
      padding: EdgeInsets.symmetric(
          vertical: AppSizes.height.h8, horizontal: AppSizes.width.w16),
      child: Row(
        children: [
          CustomIcon(
            path: AppSvgs.tablerCarFilledSvg,
            size: AppSizes.square.r32,
          ),
          SizedBox(width: AppSizes.width.w12),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                'Cuốc xe: $pickUpAddress → $dropOffAddress',
                style: AppStyle.body15RegularTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h4),
              CustomText(
                DatetimeUtils.formatDateTime(timeCreateAt),
                style: AppStyle.body12RegularSecondary,
              ),
            ],
          ))
        ],
      ),
    );
  }
}
