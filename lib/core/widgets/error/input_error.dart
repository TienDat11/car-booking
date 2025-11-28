// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_svg/svg.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class InputError extends StatelessWidget {
  const InputError(
      {super.key,
      required String? message,
      this.isError = true,
      this.mainAxisAlignment})
      : _message = message;

  final String? _message;
  final bool isError;
  final MainAxisAlignment? mainAxisAlignment;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(
          AppSvgs.errorIcSvg,
          width: AppSizes.square.r12,
          height: AppSizes.square.r12,
          color: isError ? AppColor.accentAlert : AppColor.textSecondary,
        ),
        SizedBox(
          width: AppSizes.width.w4,
        ),
        Expanded(
          child: CustomText(
            _message!,
            style: isError
                ? AppStyle.body12RegularItalicAccentAlert
                : AppStyle.body12RegularSecondary,
          ),
        ),
      ],
    );
  }
}
