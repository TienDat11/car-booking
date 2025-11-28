// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class SuccessWidget extends StatelessWidget {
  const SuccessWidget({
    super.key,
    required this.title,
    required this.content,
    this.subContent,
    this.iconColor,
  });
  final String title;
  final String content;
  final String? subContent;
  final Color? iconColor;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomIcon(
          path: AppSvgs.successIcSvg,
          size: AppSizes.square.r80,
          color: iconColor,
        ),
        SizedBox(height: AppSizes.height.h24),
        CustomText(
          title,
          style: AppStyle.heading20BoldTextPrimary,
        ),
        SizedBox(height: AppSizes.height.h16),
        CustomText(
            textAlign: TextAlign.center,
            content,
            style: AppStyle.body15RegularTextPrimary2),
        if (subContent != null) ...[
          SizedBox(height: AppSizes.height.h16),
          CustomText(
              textAlign: TextAlign.center,
              subContent!,
              style: AppStyle.body15RegularTextPrimary2)
        ]
      ],
    );
  }
}
