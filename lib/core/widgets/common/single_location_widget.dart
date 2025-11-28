// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class SingleLocationWidget extends StatelessWidget {
  final String title;
  final String address;

  const SingleLocationWidget({
    super.key,
    required this.title,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomIcon(
              path: AppSvgs.locationIcSvg,
              color: AppColor.neutral900,
              size: AppSizes.square.r20,
            ),
            SizedBox(width: AppSizes.width.w12),
            Expanded(
              child: CustomText(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyle.heading16SemiBoldTextPrimary,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSizes.height.h4),
        CustomText(
          address,
          style: AppStyle.body16RegularTextPrimary,
        ),
      ],
    );
  }
}
