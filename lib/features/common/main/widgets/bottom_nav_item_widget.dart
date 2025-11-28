// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_svg/flutter_svg.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class BottomNavItem {
  final String iconPath;
  final String label;

  BottomNavItem({required this.iconPath, required this.label});
}

class BottomNavItemWidget extends StatelessWidget {
  final String iconPath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const BottomNavItemWidget({
    super.key,
    required this.iconPath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: AppSizes.height.h12,
            horizontal: AppSizes.width.w4,
          ).copyWith(top: AppSizes.height.h8),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: isSelected ? AppColor.primary : Colors.transparent,
                width: AppSizes.square.r4,
              ),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                iconPath,
                width: AppSizes.square.r24,
                height: AppSizes.square.r24,
                color: isSelected ? AppColor.primary : AppColor.textSecondary,
              ),
              SizedBox(height: AppSizes.height.h4),
              CustomText(
                label,
                style: AppStyle.body12SemiBoldTextPrimary.copyWith(
                  color: isSelected ? AppColor.primary : AppColor.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
