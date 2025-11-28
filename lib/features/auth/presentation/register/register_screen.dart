// Flutter imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_images.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/divider/custom_icon_divider.dart';
import 'package:carbooking/data/request/auth/register_body.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/features/auth/presentation/login/bloc/login_bloc.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:carbooking/core/widgets/error/input_error.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/domain/repositories/storage_repository.dart';
import 'package:carbooking/features/auth/presentation/register/bloc/register_bloc.dart';
import 'package:carbooking/features/auth/presentation/register/register_screen.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/appbar/custom_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/auth_bottom_bar.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/custom-text-field/required_text_field.dart';
import 'package:carbooking/core/widgets/dropdown/required_dropdown.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

part 'register_screen_mixin.dart';

@RoutePage()
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with RegisterScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomAppbar(
        showBack: true,
        title: 'Đăng ký ${context.isDriver ? 'Tài xế' : 'Đối tác'}',
        subTitle: 'Cùng Connect kiếm thu nhập nhé!',
      ),
      body: Form(
        key: _formKey,
        child: CustomCard(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomText('Đăng ký ${context.isDriver ? 'Tài xế' : 'Đối tác'}',
                    style: AppStyle.heading20BoldPrimary),
                SizedBox(height: AppSizes.height.h16),
                if (context.isDriver) ...[
                  RegisterStepIndicator(currentStep: 1),
                  SizedBox(height: AppSizes.height.h16),
                ],
                RequiredTextField(
                  labelText: 'Tên ${context.isDriver ? 'Tài xế' : 'Đối tác'}',
                  hintText: 'Họ và tên',
                  controller: _nameController,
                  validator: ValidateUtils.validateName,
                  textInputType: TextInputType.name,
                ),
                SizedBox(height: AppSizes.height.h16),
                BlocSelector<RegisterBloc, RegisterState, String?>(
                  selector: (state) => state.errorMessage,
                  builder: (context, errorMessage) => RequiredTextField(
                    labelText: 'Số điện thoại',
                    hintText: 'Nhập số điện thoại',
                    controller: _phoneNumberController,
                    validator: ValidateUtils.validatePhoneNumber,
                    textInputType: TextInputType.phone,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                  ),
                ),
                SizedBox(height: AppSizes.height.h16),
                RequiredTextField(
                  labelText: 'Mật khẩu',
                  hintText: 'Nhập mật khẩu',
                  controller: _passwordController,
                  isPassword: true,
                  validator: ValidateUtils.validatePassword,
                  textInputType: TextInputType.visiblePassword,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                ),
                if (context.isDriver) ..._buildDriverFields(context),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: AuthBottomBar(
        buttonText: 'Tiếp tục',
        onPressed: onRegister,
        // onPressed: () => context.router.push(RegisterDriverLicenseRoute()),
        questionText: 'Bạn đã có tài khoản? ',
        actionText: 'Đăng nhập ngay!',
        onActionTap: onGoToLogin,
      ),
    );
  }

  List<Widget> _buildDriverFields(BuildContext context) => [
        SizedBox(height: AppSizes.height.h16),
        IntrinsicHeight(
          child: Row(
            children: [
              BlocSelector<RegisterBloc, RegisterState, VehicleType?>(
                selector: (state) => state.selectedVehicleType,
                builder: (context, selectedVehicleType) => Expanded(
                  child: RequiredDropdown(
                    labelText: 'Loại xe',
                    hintText: 'Chọn loại xe',
                    unselectedTextStyle: AppStyle.body15RegularTextPrimary,
                    selectedTextStyle: AppStyle.body15RegularTextPrimary,
                    items: VehicleType.values.map((e) => e.title).toList(),
                    value: selectedVehicleType?.title,
                    validator: (v) =>
                        ValidateUtils.validateDropdown(v, 'loại xe'),
                    onChanged: (v) =>
                        onVehicleTypeChanged(VehicleType.fromValue(v!)),
                  ),
                ),
              ),
              SizedBox(width: AppSizes.width.w16),
              BlocSelector<RegisterBloc, RegisterState, String?>(
                selector: (state) => state.selectedVehicleBrand,
                builder: (context, selectedVehicleBrand) => Expanded(
                  child: RequiredDropdown(
                    labelText: 'Hãng xe',
                    hintText: 'Chọn hãng xe', // chỉ hiện khi value = null
                    items: carBrands,
                    value: selectedVehicleBrand, // có thể null
                    validator: (v) =>
                        ValidateUtils.validateDropdown(v, 'hãng xe'),
                    onChanged: (v) => onVehicleBrandChanged(v!),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSizes.height.h16),
        IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: RequiredTextField(
                    labelText: 'Biển số xe',
                    hintText: 'VD: 51B-123.45',
                    controller: _licensePlateController,
                    textInputType: TextInputType.text,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (v) =>
                        ValidateUtils.validateRequired(v, 'biển số xe')),
              ),
              SizedBox(width: AppSizes.width.w16),
              BlocSelector<RegisterBloc, RegisterState, String?>(
                selector: (state) => state.selectedVehicleColor,
                builder: (context, selectedVehicleColor) => Expanded(
                  child: RequiredDropdown(
                    labelText: 'Màu xe',
                    hintText: 'Chọn màu xe',
                    items: carColors,
                    value: selectedVehicleColor, // có thể null
                    validator: (v) =>
                        ValidateUtils.validateDropdown(v, 'màu xe'),
                    onChanged: (v) => onVehicleColorChanged(v!),
                  ),
                ),
              ),
            ],
          ),
        ),
      ];
}
