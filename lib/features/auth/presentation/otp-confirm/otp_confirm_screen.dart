// Flutter imports:
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/data/request/auth/forgot_password_verify_body.dart';
import 'package:carbooking/features/auth/presentation/otp-confirm/bloc/otp_confirm_bloc.dart';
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
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'otp_confirm_screen_mixin.dart';

@RoutePage()
class OtpConfirmScreen extends StatefulWidget {
  const OtpConfirmScreen({super.key, this.phoneNumber});
  final String? phoneNumber;

  @override
  State<OtpConfirmScreen> createState() => _OtpConfirmScreenState();
}

class _OtpConfirmScreenState extends State<OtpConfirmScreen>
    with OtpConfirmScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: const CustomSmallAppbar(title: 'Nhập mã OTP'),
      body: BlocListener<OtpConfirmBloc, OtpConfirmState>(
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
                validator: ValidateUtils.validateOtp,
                textInputType: TextInputType.number,
                controller: _otpController,
                hintText: 'OTP',
                labelText: 'Nhập Mật khẩu mới',
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              SizedBox(height: AppSizes.height.h16),
              RichText(
                text: TextSpan(
                  text:
                      'Mã xác minh đã được gửi qua Số điện thoại đăng ký tài khoản ',
                  style: AppStyle.body15RegularSecondary,
                  children: [
                    TextSpan(
                      text: '${widget.phoneNumber}.',
                      style: AppStyle.body15RegularPhone,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AuthBottomBar(
        buttonText: 'Tiếp tục',
        onPressed: onSubmitOtp,
      ),
    );
  }
}
