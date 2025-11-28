// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_svg/svg.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_shadow.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_svgs.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key, this.onPressed});
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed ??
          () {
            context.router.back();
          },
      padding: EdgeInsets.zero,
      icon: Container(
        width: AppSizes.square.r48,
        height: AppSizes.square.r48,
        padding: EdgeInsets.all(AppSizes.square.r12),
        decoration: BoxDecoration(
          color: AppColor.surfaceWhite,
          shape: BoxShape.circle,
          boxShadow: [AppShadow.medium],
        ),
        child: SvgPicture.asset(
          AppSvgs.arrowLeftIcSvg,
          width: AppSizes.square.r24,
          height: AppSizes.square.r24,
        ),
      ),
    );
  }
}
