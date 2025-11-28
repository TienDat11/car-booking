// Flutter imports:
import 'package:carbooking/core/constants/constants.dart';
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';

class ScheduledRideItemWidget extends StatelessWidget {
  const ScheduledRideItemWidget({
    super.key,
    this.title,
    this.dateTime,
    this.onTap,
  });

  final String? title;
  final DateTime? dateTime;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSizes.height.h8),
      child: InkWell(
        onTap: onTap,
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
                    title ?? Constants.kEmpty,
                    style: AppStyle.body15RegularTextPrimary,
                  ),
                  SizedBox(height: AppSizes.height.h4),
                  RichText(
                      text: TextSpan(
                          style: AppStyle.body14RegularTextSecondary,
                          text: 'Ngày hẹn: ',
                          children: [
                        TextSpan(
                          style: AppStyle.body14RegularTextAccessAlert,
                          text: dateTime != null
                              ? DatetimeUtils.formatDateTime(dateTime!)
                              : Constants.kEmpty,
                        )
                      ]))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
