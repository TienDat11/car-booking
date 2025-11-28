// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';

class CustomCircleButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String? iconPath;
  final Color? iconColor;
  final double? iconSize;
  final Color? backgroundColor;
  final double? size; // Kích thước button (cả chiều rộng và cao)

  const CustomCircleButton({
    super.key,
    this.onPressed,
    this.iconPath,
    this.iconColor,
    this.iconSize,
    this.backgroundColor,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final buttonSize = size ?? AppSizes.square.r56;

    return ElevatedButton(
      onPressed: onPressed ?? () {},
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(), // Đảm bảo là hình tròn
        backgroundColor: backgroundColor ?? AppColor.primary,
        fixedSize: Size(buttonSize, buttonSize), // Chiều dài = chiều rộng
        padding: EdgeInsets.zero, // Không padding thừa
      ),
      child: CustomIcon(
        path: iconPath ?? AppSvgs.powerIc,
        color: iconColor ?? AppColor.white,
        size: iconSize ?? AppSizes.square.r24,
      ),
    );
  }
}
