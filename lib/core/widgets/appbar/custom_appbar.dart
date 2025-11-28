// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({
    super.key,
    this.title,
    this.subTitle,
    this.location,
    this.titleWidget,
    this.showNotification = false,
    this.showBack = false,
    this.onBack,
    this.hasUnread = false,
  });

  final Widget? titleWidget;
  final String? title;
  final String? subTitle;
  final String? location;
  final bool showNotification;
  final bool showBack;
  final VoidCallback? onBack;
  final bool hasUnread;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.width.w16,
      ).copyWith(
        bottom: AppSizes.height.h16,
        top: MediaQuery.of(context).padding.top + AppSizes.height.h22,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: AppColor.primaryGradient,
          stops: const [0.21, 1],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // title / subtitle
          if (titleWidget != null)
            Expanded(child: titleWidget!)
          else
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (showBack) ...[
                        InkWell(
                          onTap: onBack ?? () => context.router.pop(),
                          child: Icon(
                            Icons.arrow_back,
                            color: AppColor.surfaceWhite,
                            size: AppSizes.square.r24,
                          ),
                        ),
                        SizedBox(width: AppSizes.width.w12),
                      ],
                      Expanded(
                        child: CustomText(
                          title ?? '',
                          style: AppStyle.heading20BoldWhite,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  if (subTitle != null && subTitle!.isNotEmpty)
                    CustomText(subTitle!, style: AppStyle.k12RegularWhite),
                ],
              ),
            ),

          SizedBox(width: AppSizes.width.w10),

          // location
          if (location != null)
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.width.w12,
                vertical: AppSizes.height.h8,
              ),
              decoration: BoxDecoration(
                color: AppColor.surfaceWhite,
                borderRadius: BorderRadius.circular(99.r),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 0),
                    blurRadius: AppSizes.square.r12,
                    color: AppColor.black.withOpacity(0.05),
                  ),
                ],
              ),
              child: CustomText(
                location ?? 'Vị Trí chưa xác định',
                style: AppStyle.body12SemiBoldTextPrimary,
              ),
            ),

          // notification
          if (showNotification) ...[
            SizedBox(width: AppSizes.width.w8),
            InkWell(
              onTap: () => context.router.push(NotificationRoute()),
              child: Container(
                width: AppSizes.square.r34,
                height: AppSizes.square.r34,
                decoration: BoxDecoration(
                  color: AppColor.surfaceGrey,
                  shape: BoxShape.circle,
                ),
                padding: EdgeInsets.all(AppSizes.square.r5),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomIcon(
                      path: AppSvgs.notificationIcSvg,
                      color: AppColor.primary,
                    ),

                    // 🔴 CHỈ SHOW KHI CÓ UNREAD
                    if (hasUnread)
                      Positioned(
                        right: 1.5,
                        top: 1.5,
                        child: Container(
                          width: AppSizes.square.r9,
                          height: AppSizes.square.r9,
                          decoration: BoxDecoration(
                            color: AppColor.accentAlert,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColor.primary,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(127.0.h);
}
