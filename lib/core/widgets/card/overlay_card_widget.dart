import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:flutter/material.dart';

class OverlayCard extends StatelessWidget {
  final Widget child;
  const OverlayCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: Container(
            color: AppColor.black.withOpacity(0.5),
          ),
        ),

        Positioned(
          left: AppSizes.width.w16,
          right: AppSizes.width.w16,
          child: Container(
            decoration: BoxDecoration(
              color: AppColor.surfaceWhite,
              borderRadius: BorderRadius.circular(AppSizes.square.r16),
            ),
            padding: AppPadding.viewPaddingHori16Veti24,
            child: child,
          ),
        ),
      ],
    );
  }
}
