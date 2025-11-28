// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.icon,
    this.iconSize,
    this.textStyle,
    this.isExpanded = true,
    this.gradient,
  });

  /// Factory constructor for small button
  factory CustomButton.small({
    Key? key,
    required String text,
    void Function()? onPressed,
    String? icon,
    double? iconSize,
    Color? backgroundColor,
    Color? foregroundColor,
    Gradient? gradient,
    bool isExpanded = true,
    double? width,
    double? height,
  }) {
    return CustomButton(
      key: key,
      text: text,
      onPressed: onPressed,
      icon: icon,
      iconSize: iconSize ?? AppSizes.square.r20,
      height: height ?? AppSizes.height.h48,
      width: width,
      textStyle: AppStyle.buttonMedium16,
      borderRadius: BorderRadius.circular(AppSizes.square.r12),
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.width.w12,
        vertical: AppSizes.height.h10,
      ),
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      gradient: gradient,
      isExpanded: isExpanded,
    );
  }

  final void Function()? onPressed;
  final String text;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;
  final String? icon;
  final double? iconSize;
  final TextStyle? textStyle;
  final bool isExpanded;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? (isExpanded ? double.infinity : null),
      height: height ?? AppSizes.height.h56,
      decoration: BoxDecoration(
        gradient: backgroundColor == null
            ? LinearGradient(
                colors: AppColor.primaryGradient,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter)
            : null,
        color: gradient == null ? (backgroundColor ?? AppColor.primary) : null,
        borderRadius: borderRadius != null
            ? borderRadius as BorderRadius
            : BorderRadius.circular(AppSizes.square.r12),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: Colors.transparent, // để lộ gradient
          shadowColor: Colors.transparent,
          padding: padding ??
              EdgeInsets.symmetric(
                horizontal: AppSizes.width.w16,
                vertical: AppSizes.height.h12,
              ),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius?.resolve(TextDirection.ltr) ??
                BorderRadius.circular(AppSizes.square.r12),
          ),
        ),
        child: Row(
          mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              CustomIcon(
                path: icon!,
                size: iconSize ?? AppSizes.square.r24,
                color: foregroundColor ?? AppColor.surfaceWhite,
              ),
              SizedBox(width: AppSizes.width.w8),
            ],
            CustomText(
              text,
              style: textStyle ??
                  AppStyle.buttonLarge18Medium.copyWith(
                    color: foregroundColor ?? AppColor.surfaceWhite,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
