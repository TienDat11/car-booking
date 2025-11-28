// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/domain/enums/auth_screen_type.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/success_widget.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';

// ignore: unused_import

@RoutePage()
class AccountDeleteSuccessScreen extends StatefulWidget {
  const AccountDeleteSuccessScreen({super.key});

  @override
  State<AccountDeleteSuccessScreen> createState() =>
      _AccountDeleteSuccessScreenState();
}

class _AccountDeleteSuccessScreenState
    extends State<AccountDeleteSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSizes.width.w16)
            .copyWith(top: context.paddingTop + AppSizes.height.h39),
        child: Column(
          children: [
            SuccessWidget(
              iconColor: AppColor.accentAlert,
              title: 'Đã xoá tài khoản',
              content:
                  'Tài khoản của bạn đã được xoá thành công. Tất cả dữ liệu liên quan đã bị xoá vĩnh viễn và không thể khôi phục.',
              subContent:
                  'Cảm ơn bạn đã đồng hành cùng chúng tôi trong thời gian qua.',
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Đăng ký tài khoản mới',
          onPressed: () {
            context.router.replaceAll([
              WelcomeRoute(),
              RoleSelectionRoute(authScreenType: AuthScreenType.register)
            ]);
          },
        ),
      ),
    );
  }
}
