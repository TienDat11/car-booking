// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_svg/flutter_svg.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_svgs.dart';

class CustomRadioCard extends StatelessWidget {
  final bool isSelected;
  final VoidCallback? onTap;
  final Widget child;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final bool isBorder;
  final double borderWidth;
  final String? customSelectedIcon;
  final String? customUnselectedIcon;

  const CustomRadioCard({
    super.key,
    required this.isSelected,
    required this.child,
    this.onTap,
    this.borderRadius,
    this.padding,
    this.isBorder = false,
    this.borderWidth = 1,
    this.customSelectedIcon,
    this.customUnselectedIcon,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = isSelected
        ? AppColor.primary
        : (isBorder ? AppColor.neutral200 : Colors.transparent);

    return InkWell(
      borderRadius: borderRadius ??
          BorderRadius.all(Radius.circular(AppSizes.square.r12)),
      onTap: onTap,
      child: Container(
        padding: padding ??
            EdgeInsets.symmetric(
                horizontal: AppSizes.width.w16, vertical: AppSizes.height.h12),
        decoration: BoxDecoration(
          borderRadius: borderRadius ??
              BorderRadius.all(Radius.circular(AppSizes.square.r12)),
          color: isSelected ? AppColor.primaryLight : Colors.transparent,
          border: Border.all(color: borderColor, width: borderWidth),
        ),
        child: Row(
          children: [
            SizedBox(width: AppSizes.width.w24),
            Expanded(child: child),
            SvgPicture.asset(
              isSelected
                  ? (customSelectedIcon ?? AppSvgs.radioSelectedSvg)
                  : (customUnselectedIcon ?? AppSvgs.radioUnselectedSvg),
              width: AppSizes.width.w24,
            ),
          ],
        ),
      ),
    );
  }
}
