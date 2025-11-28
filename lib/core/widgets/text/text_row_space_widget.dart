// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/constants/constants.dart';

class TextRowSpaceWidget extends StatelessWidget {
  const TextRowSpaceWidget(
      {super.key,
      this.leftText,
      this.rightText,
      this.leftWidget,
      this.rightWidget,
      this.leftTextStyle,
      this.rightTextStyle,
      this.mainAxisAlignment,
      this.crossAxisAlignment});
  final String? leftText;
  final String? rightText;
  final TextStyle? leftTextStyle;
  final TextStyle? rightTextStyle;
  final Widget? leftWidget;
  final Widget? rightWidget;
  final MainAxisAlignment? mainAxisAlignment;
  final CrossAxisAlignment? crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.spaceBetween,
      crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.start,
      textBaseline: crossAxisAlignment == CrossAxisAlignment.baseline
          ? TextBaseline.alphabetic
          : null,
      children: [
        Expanded(
            child: leftWidget ??
                CustomText(leftText ?? Constants.kEmpty,
                    style:
                        leftTextStyle ?? AppStyle.heading15SemiBoldSecondary)),
        SizedBox(width: AppSizes.width.w6),
        rightWidget ??
            CustomText(rightText ?? Constants.kEmpty,
                style: rightTextStyle ?? AppStyle.heading15SemiBoldSecondary),
      ],
    );
  }
}
