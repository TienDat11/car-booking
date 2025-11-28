// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_svg/flutter_svg.dart';

// Project imports:
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

//Dùng trong các màn hình con
class CustomSmallAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomSmallAppbar(
      {super.key,
      required this.title,
      this.style,
      this.rightTitle,
      this.onBack});
  final String title;
  final TextStyle? style;
  final Widget? rightTitle;
  final Function()? onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.width.w16,
      ).copyWith(top: MediaQuery.of(context).padding.top + AppSizes.height.h22),
      color: Colors.transparent,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              if (onBack != null) {
                onBack!();
              } else {
                Navigator.of(context).pop();
              }
            },
            child: SvgPicture.asset(
              AppSvgs.arrowLeftIcSvg,
              width: AppSizes.square.r24,
              height: AppSizes.square.r24,
            ),
          ),
          Row(mainAxisSize: MainAxisSize.min, children: [
            CustomText(title,
                style: style ?? AppStyle.heading20BoldTextPrimary),
            if (rightTitle != null) ...[
              SizedBox(
                width: AppSizes.width.w8,
              ),
              rightTitle!
            ]
          ]),
          SizedBox(width: AppSizes.width.w24),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(AppSizes.height.h74);
}
