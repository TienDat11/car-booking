// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/appbar/custom_appbar.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class ChatDetailAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  const ChatDetailAppBarWidget({
    super.key,
    this.name,
    this.ontap,
  });
  final String? name;
  final void Function()? ontap;

  @override
  Widget build(BuildContext context) {
    return CustomAppbar(
      titleWidget: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: ontap,
                child: CustomIcon(
                    path: AppSvgs.arrowLeftIcSvg,
                    size: AppSizes.square.r24,
                    color: AppColor.white),
              ),
              SizedBox(width: AppSizes.width.w12),
              CustomText(
                name ?? '--:--',
                style: AppStyle.heading20BoldWhite,
              ),
            ],
          ),
          CustomText(
            'Tin nhắn sẽ được duy trì trong 24h sau chuyến đi.',
            style: AppStyle.k12RegularWhite,
          ),
        ],
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(172.h);
}
