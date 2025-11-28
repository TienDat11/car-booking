// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_shadow.dart';
import 'package:carbooking/core/constants/app_sizes.dart';

class CustomBottomBar extends StatelessWidget {
  const CustomBottomBar({super.key, this.child});
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.width.w16,
          vertical: AppSizes.height.h8,
        ).copyWith(
            bottom:
                MediaQuery.of(context).viewInsets.bottom + AppSizes.height.h40),
        decoration: BoxDecoration(
          color: AppColor.surfaceWhite,
          boxShadow: [AppShadow.light],
        ),
        child: child,
      ),
    );
  }
}
