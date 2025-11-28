import 'package:auto_route/auto_route.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

@RoutePage()
class AutoRenewalOffScreen extends StatelessWidget {
  const AutoRenewalOffScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView(
      appBar: const CustomSmallAppbar(title: 'Tắt tự động gia hạn'),
      body: Padding(
        padding: AppPadding.viewPaddingHori16Veti24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(AppSvgs.autoRenewal),
            SizedBox(height: AppSizes.height.h16),
            CustomText(
              'Bạn sẽ phải tự gia hạn hoạt động thủ công nếu tắt tính năng tự động gia hạn.',
              textAlign: TextAlign.center,
              style: AppStyle.body15RegularTextPrimary,
            ),
            CustomText(
              'Bạn chắc chắn muốn tắt chứ?',
              style: AppStyle.body15RegularTextPrimary,
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        child: Row(
          children: [
            Expanded(
              flex: 5,
              child: CustomOutlinedButton(
                text: 'Giữ lại',
                foregroundColor: AppColor.textPrimary,
                onPressed: () => context.router.pop(),
              ),
            ),
            SizedBox(width: AppSizes.width.w8),
            Expanded(
              flex: 5,
              child: CustomOutlinedButton(
                text: 'Tắt tự động',
                foregroundColor: AppColor.white,
                backgroundColor: AppColor.accentAlert,
                onPressed: () => context.router.pop(true),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
