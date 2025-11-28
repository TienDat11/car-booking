import 'package:flutter/widgets.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class CustomSingleLocation extends StatelessWidget {
  final String title;
  final String address;
  final String iconPath;
  final Color iconColor;

  const CustomSingleLocation({
    super.key,
    required this.title,
    required this.address,
    this.iconPath = AppSvgs.locationIcSvg,
    this.iconColor = AppColor.neutral900,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomIcon(
          path: iconPath,
          size: AppSizes.square.r20,
          color: iconColor,
        ),
        SizedBox(width: AppSizes.width.w12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                title,
                style: AppStyle.heading15SemiBoldSecondary,
              ),
              SizedBox(height: AppSizes.height.h4),
              CustomText(
                address,
                style: AppStyle.body15RegularTextPrimary,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
