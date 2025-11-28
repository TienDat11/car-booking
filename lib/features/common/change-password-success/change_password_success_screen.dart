// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/domain/enums/auth_screen_type.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/success_widget.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';

@RoutePage()
class ChangePasswordSuccessScreen extends StatelessWidget {
  const ChangePasswordSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSizes.width.w16)
            .copyWith(top: context.paddingTop + AppSizes.height.h39),
        child: SuccessWidget(
            title: 'Thay đổi mật khẩu thành công!',
            content:
                'Mật khẩu của bạn đã được thay đổi thành công. Vui lòng đăng nhập lại để tiếp tục sử dụng ứng dụng!'),
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Đăng nhập ngay',
          onPressed: () {
            context.router.replaceAll([
              WelcomeRoute(),
              RoleSelectionRoute(authScreenType: AuthScreenType.login)
            ]);
          },
        ),
      ),
    );
  }
}
