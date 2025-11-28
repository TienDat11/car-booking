import 'package:carbooking/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_svgs.dart';

class RegisterStepIndicator extends StatelessWidget {
  final int currentStep;

  const RegisterStepIndicator({
    super.key,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    const Color doneColor = Color(0xFF00C853); // xanh lá (đã hoàn thành)
    const Color inactiveColor = Color(0xFFD3D3D3); // xám (chưa đến)

    Color getStepColor(int stepIndex) {
      if (currentStep == stepIndex) return AppColor.primary; // bước hiện tại
      if (currentStep > stepIndex) return doneColor; // bước đã qua
      return inactiveColor; // bước chưa tới
    }

    Widget buildStep(String asset, int stepIndex) {
      return SvgPicture.asset(
        asset,
        colorFilter: ColorFilter.mode(
          getStepColor(stepIndex),
          BlendMode.srcIn,
        ),
      );
    }

    Widget buildDivider(int fromStep) {
      // Thanh nối giữa fromStep và fromStep+1
      bool isDone = currentStep > fromStep;
      return Container(
        width: 68,
        height: 2,
        color: isDone ? AppColor.primary : inactiveColor,
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Step 1
        buildStep(AppSvgs.infoCircle, 1),
        SizedBox(width: AppSizes.width.w8),
        buildDivider(1),
        SizedBox(width: AppSizes.width.w8),

        // Step 2
        buildStep(AppSvgs.materialSymbosisCard, 2),
        SizedBox(width: AppSizes.width.w8),
        buildDivider(2),
        SizedBox(width: AppSizes.width.w8),

        // Step 3
        buildStep(AppSvgs.iconCheck, 3),
      ],
    );
  }
}
