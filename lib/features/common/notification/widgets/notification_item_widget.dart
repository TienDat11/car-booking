// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

// ignore: must_be_immutable
class NotificationItemWidget extends StatelessWidget {
  const NotificationItemWidget({
    super.key,
    this.title,
    this.subTitle,
    this.icon,
    this.isRead = false,
    this.onTap,
    this.iconColor,
  });
  final String? title;
  final String? subTitle;
  final String? icon;
  final bool isRead;
  final void Function()? onTap;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppSizes.square.r16),
        decoration: BoxDecoration(
            color: isRead ? Colors.transparent : AppColor.primaryLight,
            border: Border(
                bottom: BorderSide(width: 0.5.h, color: AppColor.neutral200))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CustomIcon(
                  path: icon ?? AppSvgs.tickSquareIc,
                  color: iconColor,
                ),
                SizedBox(width: AppSizes.width.w12),
                Expanded(
                  child: CustomText(title ?? '--:--',
                      style: AppStyle.heading15SemiBoldTextPrimary),
                )
              ],
            ),
            SizedBox(height: AppSizes.height.h4),
            CustomText(
              subTitle ?? '--:--',
              textAlign: TextAlign.start,
              style: AppStyle.body14RegularTextPrimary,
            )
          ],
        ),
      ),
    );
  }
}
