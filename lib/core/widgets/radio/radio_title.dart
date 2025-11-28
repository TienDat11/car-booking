// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';

class RadioTitle extends StatelessWidget {
  final String title;
  final bool isSelected;
  final double? space;
  final TextStyle? textStyle;
  final void Function()? onTap;

  const RadioTitle(
      {super.key,
      required this.title,
      required this.isSelected,
      this.space,
      this.textStyle,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
            horizontal: AppSizes.width.w8, vertical: AppSizes.height.h12),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.primaryLight : AppColor.surfaceWhite,
          borderRadius: BorderRadius.circular(AppSizes.square.r12),
          border: GradientBoxBorder(
            gradient: isSelected
                ? LinearGradient(
                    colors: AppColor.primaryGradient,
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter)
                : LinearGradient(
                    colors: [AppColor.neutral200, AppColor.neutral200]),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              isSelected
                  ? AppSvgs.radioSelectedSvg
                  : AppSvgs.radioUnselectedSvg,
              width: AppSizes.square.r24,
              height: AppSizes.square.r24,
            ),
            SizedBox(width: space ?? 0.5.w),
            CustomText(title,
                style: textStyle ?? AppStyle.body15RegularSecondary),
          ],
        ),
      ),
    );
  }
}
