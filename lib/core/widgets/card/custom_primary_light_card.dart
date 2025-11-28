// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_shadow.dart';
import 'package:carbooking/core/constants/app_sizes.dart';

class CustomPrimaryLightCard extends StatelessWidget {
  const CustomPrimaryLightCard({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSizes.square.r12),
      decoration: BoxDecoration(
        color: AppColor.primaryLight,
        border: Border.all(
          color: AppColor.primary,
          width: AppSizes.square.r1,
        ),
        borderRadius: BorderRadius.circular(AppSizes.square.r16),
        boxShadow: [AppShadow.medium],
      ),
      child: child,
    );
  }
}
