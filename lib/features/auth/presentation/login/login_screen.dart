// Flutter imports:
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/utils/contact_zalo_utils.dart';
import 'package:carbooking/core/widgets/error/input_error.dart';
import 'package:carbooking/data/request/auth/login_body.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/domain/repositories/storage_repository.dart';
import 'package:carbooking/features/auth/presentation/login/bloc/login_bloc.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/appbar/custom_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/auth_bottom_bar.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/custom-text-field/required_text_field.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_screen_mixin.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with LoginScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomAppbar(
        title: 'Đăng nhập ${context.isDriver ? 'Tài xế' : 'Đối tác'}',
        subTitle: 'Cùng Connect kiếm thu nhập nhé!',
        showBack: true,
      ),
      body: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state.success) {
            context.router.pushAndPopUntil(
              const MainRoute(),
              predicate: (_) => false,
            );
          }
        },
        child: Form(
          key: _formKey,
          child: CustomCard(
            child: SingleChildScrollView(
              child: BlocSelector<LoginBloc, LoginState, String>(
                selector: (state) {
                  return state.errorMessage;
                },
                builder: (context, errorMessage) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomText(
                        context.isDriver ? 'Tài xế' : 'Đối tác',
                        style: AppStyle.heading20BoldPrimary,
                      ),
                      if (!errorMessage.isNullOrEmpty) ...[
                        SizedBox(height: AppSizes.height.h16),
                        InputError(
                          message: errorMessage,
                          mainAxisAlignment: MainAxisAlignment.center,
                          isError: true,
                        ),
                        SizedBox(height: AppSizes.height.h16),
                      ],
                      RequiredTextField(
                        labelText: 'Số điện thoại',
                        hintText: 'Nhập số điện thoại',
                        controller: _phoneNumberController,
                        validator: ValidateUtils.validatePhoneNumber,
                        textInputType: TextInputType.phone,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      const SizedBox(height: 16.0),
                      RequiredTextField(
                        labelText: 'Mật khẩu',
                        hintText: 'Nhập Mật khẩu',
                        controller: _passwordController,
                        isPassword: true,
                        validator: ValidateUtils.validatePassword,
                        textInputType: TextInputType.visiblePassword,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                      ),
                      const SizedBox(height: 8.0),
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          // onTap: () => openZalo(driverInfo.zaloLink),
                          onTap: () async {
                            final error = _bloc.add(
                              LoginEvent.contactZalo(),
                            );
                          },
                          child: CustomText(
                            'Quên mật khẩu?',
                            style: AppStyle.body15RegularSecondaryItalic,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: AuthBottomBar(
        buttonText: 'Đăng nhập',
        onPressed: onLoginRequest,
        questionText: 'Bạn chưa có tài khoản? ',
        actionText: 'Đăng ký ngay!',
        onActionTap: onPushToRegister,
      ),
    );
  }
}
