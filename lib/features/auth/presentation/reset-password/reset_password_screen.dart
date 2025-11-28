// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/data/request/auth/forgot_password_reset_body.dart';
import 'package:carbooking/features/auth/presentation/reset-password/bloc/reset_password_bloc.dart';
import 'package:flutter/widgets.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/auth_bottom_bar.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/custom-text-field/required_text_field.dart';
import 'package:carbooking/core/utils/validator_utils.dart';

part 'reset_password_screen_mixin.dart';

@RoutePage()
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen(
      {super.key, required this.phoneNumber, required this.otp});
  final String phoneNumber;
  final String otp;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen>
    with ResetPasswordScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: const CustomSmallAppbar(title: 'Cài lại mật khẩu'),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: AppPadding.viewPaddingHori16Veti24,
          children: [
            RequiredTextField(
              labelText: 'Nhập Mật khẩu mới',
              hintText: 'Password',
              controller: _passwordController,
              isPassword: true,
              validator: ValidateUtils.validatePassword,
              textInputType: TextInputType.visiblePassword,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              guidanceMessage:
                  'Mật khẩu phải có ít nhất 8 ký tự, bao gồm chữ hoa, chữ thường, số và ký tự đặc biệt.',
            ),
            SizedBox(height: AppSizes.height.h16),
            RequiredTextField(
              labelText: 'Nhập lại Mật khẩu mới',
              hintText: 'Password',
              controller: _confirmPasswordController,
              isPassword: true,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) => ValidateUtils.validateConfirmPassword(
                  value, _passwordController.text),
              textInputType: TextInputType.visiblePassword,
            ),
          ],
        ),
      ),
      bottomNavigationBar: AuthBottomBar(
        buttonText: 'Lưu Mật khẩu mới',
        onPressed: onSubmit,
      ),
    );
  }
}
