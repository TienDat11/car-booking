// Flutter imports:
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:carbooking/domain/enums/auth_screen_type.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_images.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/background/gradient_background.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

part 'register_success_screen_mixin.dart';

@RoutePage()
class RegisterSuccessScreen extends StatefulWidget {
  const RegisterSuccessScreen({super.key});

  @override
  State<RegisterSuccessScreen> createState() => _RegisterSuccessScreenState();
}

class _RegisterSuccessScreenState extends State<RegisterSuccessScreen>
    with RegisterSuccessScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      body: GradientBackground(
        child: Padding(
          padding: EdgeInsets.only(
            top: context.paddingTop + AppSizes.height.h100,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Image.asset(
                AppImages.newLogo,
                width: 186.w,
              ),
              SizedBox(height: AppSizes.height.h16),
              CustomCard(
                child: Column(
                  children: [
                    SvgPicture.asset(
                      AppSvgs.successIcSvg,
                      width: AppSizes.width.w80,
                    ),
                    SizedBox(height: AppSizes.height.h16),
                    CustomText(
                      'Đăng ký thành công',
                      style: AppStyle.heading20BoldPrimary,
                    ),
                    SizedBox(height: AppSizes.height.h16),
                    CustomText(
                      'Bạn đã đăng ký tài khoản thành công.\nCùng Connect kiếm thêm thu nhập ngay!',
                      textAlign: TextAlign.center,
                      style: AppStyle.body15RegularSecondary,
                    ),
                    SizedBox(height: AppSizes.height.h16),
                    CustomButton(
                        text: 'Đăng nhập ngay', onPressed: onPressedToLogin),
                  ],
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
