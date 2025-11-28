// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/features/common/welcome/bloc/welcome_bloc.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/domain/enums/auth_screen_type.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_images.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/background/gradient_background.dart';
import 'package:carbooking/core/widgets/bottom-sheet/app_bottom_sheet.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';

part 'welcome_screen_mixin.dart';

@RoutePage()
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with WelcomeScreenMixin {
  late WelcomeBloc _bloc;
  @override
  void initState() {
    _bloc = di.get<WelcomeBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(WelcomeEvent.initial());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Image.asset(
              AppImages.newLogo,
              width: 286.w,
            ),
            SizedBox(height: 186.0.h),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.width.w16,
                vertical: AppSizes.height.h8,
              ).copyWith(bottom: AppSizes.height.h40),
              child: Column(
                children: [
                  CustomButton(
                    text: 'Đăng nhập',
                    backgroundColor: AppColor.neutral900,
                    foregroundColor: AppColor.white,
                    onPressed: onLoginPressed,
                  ),
                  SizedBox(height: AppSizes.height.h16),
                  CustomButton(
                    text: 'Đăng ký',
                    backgroundColor: AppColor.white,
                    foregroundColor: AppColor.neutral900,
                    onPressed: onRegisterPressed,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onLoginPressed() {
    context.router
        .push(RoleSelectionRoute(authScreenType: AuthScreenType.login));
  }

  @override
  void onRegisterPressed() {
    context.router
        .push(RoleSelectionRoute(authScreenType: AuthScreenType.register));
  }
}
