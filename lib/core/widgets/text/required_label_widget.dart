// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_style.dart';

class RequiredLabelWidget extends StatelessWidget {
  const RequiredLabelWidget({
    super.key,
    required this.labelText,
    this.isRequired = true,
    this.textStyle,
  });

  final String labelText;
  final bool isRequired;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: labelText,
        style: textStyle ?? AppStyle.body15RegularTextPrimary,
        children: isRequired
            ? [
                TextSpan(
                  text: ' *',
                  style: AppStyle.body15RegularTextPrimary.copyWith(
                    color: AppColor.accentAlert,
                  ),
                ),
              ]
            : null,
      ),
    );
  }
}
