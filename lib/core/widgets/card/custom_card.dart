// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_shadow.dart';
import 'package:carbooking/core/constants/app_sizes.dart';

class CustomCard extends StatelessWidget {
  const CustomCard(
      {super.key, required this.child, this.margin, this.backgroundColor});
  final Widget child;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.square.r16),
      margin: margin ??
          EdgeInsets.all(
            AppSizes.square.r16,
          ).copyWith(
              bottom: MediaQuery.of(context).viewInsets.bottom +
                  AppSizes.square.r16),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColor.surfaceWhite,
        borderRadius: BorderRadius.circular(AppSizes.square.r12),
        boxShadow: [AppShadow.medium],
      ),
      child: child,
    );
  }
}
