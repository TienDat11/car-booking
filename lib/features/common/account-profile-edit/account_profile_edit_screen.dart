// account_profile_edit_screen.dart
import 'package:carbooking/core/constants/app_vehicle.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/data/request/update_account_profile_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/dropdown/required_dropdown.dart';
import 'package:carbooking/core/widgets/custom-text-field/required_text_field.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/scheduler.dart';
import 'bloc/account_profile_edit_bloc.dart';

part 'account_profile_edit_screen_mixin.dart';

@RoutePage()
class AccountProfileEditScreen extends StatefulWidget {
  const AccountProfileEditScreen({super.key});

  @override
  State<AccountProfileEditScreen> createState() =>
      _AccountProfileEditScreenState();
}

class _AccountProfileEditScreenState extends State<AccountProfileEditScreen>
    with AccountProfileEditScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomSmallAppbar(title: 'Thông tin tài khoản'),
      body: BlocListener<AccountProfileEditBloc, AccountProfileEditState>(
        listenWhen: (prev, curr) =>
            prev.isInitialLoading != curr.isInitialLoading,
        listener: (context, state) {
          if (!state.isInitialLoading && state.user != null) {
            final user = state.user!;
            _fullNameController.text = user.fullName;
            _phoneController.text = user.phone;
            _licensePlateController.text = user.licensePlate;
          }
        },
        child: BlocConsumer<AccountProfileEditBloc, AccountProfileEditState>(
          listener: (context, state) {
            if (state.errorMessage.isNotEmpty) {
              AppDialog.showError(context, messageError: state.errorMessage);
            }
            if (state.isSuccess) {
              editSuccess();
            }
          },
          builder: (context, state) {
            return AbsorbPointer(
              absorbing: state.isLoading,
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    RequiredTextField(
                      labelText: 'Tên tài khoản',
                      hintText: 'Họ và tên',
                      controller: _fullNameController,
                      validator: ValidateUtils.validateName,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                    ),
                    const SizedBox(height: 16),
                    RequiredTextField(
                      labelText: 'Số điện thoại',
                      hintText: 'Số điện thoại',
                      enabled: false,
                      controller: _phoneController,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                    ),
                    const SizedBox(height: 16),
                    if (context.isDriver) ...[
                      Row(
                        children: [
                          Expanded(
                            child: RequiredDropdown(
                              labelText: 'Loại xe',
                              items: VehicleType.values
                                  .map((e) => e.title)
                                  .toList(),
                              value: VehicleType.values
                                      .map((e) => e.title)
                                      .contains(state.selectedVehicleType.title)
                                  ? state.selectedVehicleType.title
                                  : null,
                              onChanged: (String? v) {
                                if (v != null) {
                                  onVehicleTypeChanged(
                                      VehicleType.fromTitle(v));
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: RequiredDropdown(
                              labelText: 'Hãng xe',
                              items: VehicleConstants.carBrands,
                              value: VehicleConstants.carBrands
                                      .contains(state.selectedVehicleBrand)
                                  ? state.selectedVehicleBrand
                                  : null,
                              onChanged: (String? val) {
                                if (val != null) {
                                  onVehicleBrandChanged(val);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: RequiredTextField(
                              labelText: 'Biển số xe',
                              hintText: 'Biển số xe',
                              controller: _licensePlateController,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: RequiredDropdown(
                              labelText: 'Màu xe',
                              items: VehicleConstants.carColors,
                              value: VehicleConstants.carColors
                                      .contains(state.selectedVehicleColor)
                                  ? state.selectedVehicleColor
                                  : null,
                              onChanged: (String? val) {
                                if (val != null) {
                                  onVehicleColorChanged(val);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ]
                  ],
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar:
          BlocBuilder<AccountProfileEditBloc, AccountProfileEditState>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: CustomButton(
              text: state.isLoading ? 'Đang lưu...' : 'Lưu chỉnh sửa',
              onPressed: state.isLoading ? null : onSubmitEditRequest,
            ),
          );
        },
      ),
    );
  }
}
