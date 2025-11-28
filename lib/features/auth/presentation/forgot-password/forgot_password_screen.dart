// Flutter imports:
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/data/request/auth/forgot_password_request_body.dart';
import 'package:carbooking/features/auth/presentation/forgot-password/bloc/forgot_password_bloc.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/auth_bottom_bar.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/custom-text-field/required_text_field.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'forgot_password_screen_mixin.dart';

@RoutePage()
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen>
    with ForgotPasswordScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: const CustomSmallAppbar(title: 'Quên mật khẩu'),
      body: BlocListener<ForgotPasswordBloc, ForgotPasswordState>(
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
                validator: ValidateUtils.validatePhoneNumber,
                controller: _phoneNumberController,
                hintText: 'Số điện thoại',
                labelText: 'Nhập Số điện thoại đăng ký tài khoản',
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              SizedBox(height: AppSizes.height.h16),
              CustomText(
                'Mã OTP sẽ được gửi qua Số điện thoại đăng ký tài khoản để xác thực hành động cài lại mật khẩu',
                style: AppStyle.body15RegularSecondary,
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: AuthBottomBar(
          buttonText: 'Tiếp tục',
          onPressed: onSubmit,
          questionText: 'Bạn chưa có tài khoản? ',
          actionText: 'Đăng ký ngay!',
          onActionTap: onRegisterNow),
    );
  }
}
