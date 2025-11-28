// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';

class GradientBackground extends StatelessWidget {
  const GradientBackground({super.key, required this.child, this.gradient});
  final Widget child;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.screenWidth,
      height: context.screenHeight,
      decoration: BoxDecoration(
        gradient: gradient ??
            LinearGradient(
              stops: const [0.21, 1.0],
              colors: AppColor.primaryGradient,
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
            ),
      ),
      child: child,
    );
  }
}
