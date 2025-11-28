// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/data/request/auth/change_password_body.dart';
import 'package:carbooking/features/common/change-password/bloc/change_password_bloc.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/custom-text-field/required_text_field.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'change_password_screen_mixin.dart';

@RoutePage()
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen>
    with ChangePasswordScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomSmallAppbar(title: 'Thông tin tài khoản'),
      body: BlocListener<ChangePasswordBloc, ChangePasswordState>(
        listener: (context, state) {
          if (!state.errorMessage.isNullOrEmpty) {
            AppDialog.showError(context, messageError: state.errorMessage!);
          }
        },
        child: Form(
          key: _formKey,
          child: ListView(
            padding: AppPadding.viewPaddingHori16Veti24,
            children: [
              RequiredTextField(
                  isPassword: true,
                  controller: _oldPasswordController,
                  validator: ValidateUtils.validatePassword,
                  labelText: 'Nhập Mật khẩu cũ',
                  hintText: 'Nhập mật khẩu cũ',
                  autovalidateMode: AutovalidateMode.onUserInteraction),
              SizedBox(height: AppSizes.height.h16),
              RequiredTextField(
                isPassword: true,
                controller: _newPasswordController,
                labelText: 'Nhập Mật khẩu mới',
                hintText: 'Nhập mật khẩu mới',
                validator: ValidateUtils.validatePassword,
                guidanceMessage:
                    'Mật khẩu phải có ít nhất 8 ký tự, bao gồm chữ hoa, chữ thường, số và ký tự đặc biệt.',
              ),
              SizedBox(height: AppSizes.height.h16),
              RequiredTextField(
                isPassword: true,
                controller: _confirmPasswordController,
                labelText: 'Nhập lại mật khẩu mới',
                hintText: 'Nhập lại mật khẩu mới',
                validator: (value) => ValidateUtils.validateConfirmPassword(
                    value, _newPasswordController.text),
                guidanceMessage:
                    'Mật khẩu phải có ít nhất 8 ký tự, bao gồm chữ hoa, chữ thường, số và ký tự đặc biệt.',
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomButton(
              text: 'Lưu Mật khẩu mới',
              onPressed: onSubmit,
            ),
            SizedBox(height: AppSizes.height.h16),
            InkWell(
              onTap: onForgotPassword,
              child: CustomText(
                'Quên mật khẩu?',
                style: AppStyle.body15RegularAccentAlert,
              ),
            )
          ],
        ),
      ),
    );
  }
}
