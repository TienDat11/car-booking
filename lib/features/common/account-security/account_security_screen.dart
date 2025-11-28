// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/usecases/user/get_account-profile_usecase.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/card/profile_card_widget.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';

part 'account_security_screen_mixin.dart';

@RoutePage()
class AccountSecurityScreen extends StatefulWidget {
  const AccountSecurityScreen({super.key});

  @override
  State<AccountSecurityScreen> createState() => _AccountSecurityScreenState();
}

class _AccountSecurityScreenState extends State<AccountSecurityScreen>
    with PartnerSecurityScreenMixin {
  final GetAccountProfileUsecase getAccountProfileUsecase = di.get();
  UserEntity? userEntity;
  bool isLoading = true;

  Future<void> initial() async {
    try {
      userEntity = await getAccountProfileUsecase();
      setState(() {
        isLoading = false;
      });
    } catch (error) {
      // Handle error, maybe show a message to the user
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    initial(); // Load the user profile data on screen initialization
  }

  @override
  Widget build(BuildContext context) {
    return BaseView(
      appBar: CustomSmallAppbar(title: 'Bảo mật'),
      body: isLoading
          ? Center(
              child:
                  CircularProgressIndicator()) // Show loading indicator while fetching data
          : ListView(
              padding: AppPadding.viewPaddingHori16Veti24,
              children: [
                if (userEntity !=
                    null) // Only show ProfileCard if userEntity is loaded
                  ProfileCardWidget(user: userEntity!),
                SizedBox(height: AppSizes.height.h16),
                _buildDeleteAccountButton(),
              ],
            ),
      bottomNavigationBar: CustomBottomBar(
              child: CustomButton(
                text: 'Thay đổi mật khẩu',
                backgroundColor: AppColor.neutral900,
                onPressed: () {
                  context.router.push(ChangePasswordRoute());
                },
              ),
            )
    );
  }

  Widget _buildDeleteAccountButton() {
    return GestureDetector(
      onTap: () {
        context.router.push(AccountDeleteRoute());
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomText(
            'Xoá tài khoản',
            style: AppStyle.body15RegularAccentAlert,
          ),
          SizedBox(width: AppSizes.width.w4),
          CustomIcon(path: AppSvgs.arrowRightSvg, size: AppSizes.square.r24)
        ],
      ),
    );
  }
}
