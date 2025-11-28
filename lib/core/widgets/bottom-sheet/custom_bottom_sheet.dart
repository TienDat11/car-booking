// Flutter imports:
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_shadow.dart';
import 'package:carbooking/core/constants/app_sizes.dart';

class CustomBottomSheet extends StatelessWidget {
  const CustomBottomSheet({
    super.key,
    required this.child,
  });
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Container(
          width: double.infinity,
          constraints: BoxConstraints(maxHeight: context.screenHeight * 0.8),
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.width.w16,
            vertical: AppSizes.height.h24,
          ).copyWith(bottom: AppSizes.height.h40),
          decoration: BoxDecoration(
            color: AppColor.surfaceWhite,
            borderRadius: BorderRadius.circular(AppSizes.square.r16),
            boxShadow: [AppShadow.medium],
          ),
          child: SingleChildScrollView(child: child)),
    );
  }
}
