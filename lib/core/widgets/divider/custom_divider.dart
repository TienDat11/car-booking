// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({
    super.key,
    this.thickness,
    this.color,
    this.padding,
    this.height,
  });
  final double? thickness;
  final double? height;
  final Color? color;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: height ?? AppSizes.height.h32,
      thickness: thickness ?? 1,
      color: color ?? AppColor.neutral200,
    );
  }
}
