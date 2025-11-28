// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/data/request/wallet-point/with_draw_body.dart';
import 'package:carbooking/features/common/ride-point-withdraw/bloc/ride_point_withdraw_bloc.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/custom-text-field/required_text_field.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'ride_point_withdraw_screen_mixin.dart';

@RoutePage()
class RidePointWithdrawScreen extends StatefulWidget {
  final int point;
  const RidePointWithdrawScreen({super.key, required this.point});

  @override
  State<RidePointWithdrawScreen> createState() =>
      _RidePointWithdrawScreenState();
}

class _RidePointWithdrawScreenState extends State<RidePointWithdrawScreen>
    with RidePointWithdrawScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomSmallAppbar(title: 'Yêu cầu rút điểm về tài khoản'),
      body: BlocListener<RidePointWithdrawBloc, RidePointWithdrawState>(
        listener: (context, state) {
          if (!state.errorMessage.isNullOrEmpty) {
            SchedulerBinding.instance.addPostFrameCallback((_) {
              AppDialog.showError(context, messageError: state.errorMessage!);
            });
          }
        },
        child: Form(
          key: _formKey,
          child: ListView(
            padding: EdgeInsets.symmetric(
                horizontal: AppSizes.width.w16, vertical: AppSizes.height.h24),
            children: [
              TextRowSpaceWidget(
                leftText: 'Số điểm hiện có',
                leftTextStyle: AppStyle.body15RegularTextPrimary,
                rightText: '${widget.point} điểm',
                rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              RequiredTextField(
                labelText: 'Nhập số điểm cần rút',
                textInputType: TextInputType.number,
                hintText: 'Nhập số điểm',
                guidanceMessage: '1 điểm tương đương với 1K',
                validator: (value) =>
                    ValidateUtils.validateRequired(value, 'số điểm'),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                onChanged: (value) {
                  if (value.isNotEmpty) {
                    int point = int.parse(value);
                    _bloc.add(RidePointWithdrawEvent.convertedAmount(point));
                  } else {
                    _bloc.add(const RidePointWithdrawEvent.convertedAmount(0));
                  }
                },
                controller: _pointController,
              ),
              SizedBox(height: AppSizes.height.h16),
              BlocSelector<RidePointWithdrawBloc, RidePointWithdrawState, int>(
                selector: (state) {
                  return state.convertedAmount;
                },
                builder: (context, convertedAmount) {
                  return TextRowSpaceWidget(
                    leftText: 'Quy đổi điểm',
                    leftTextStyle: AppStyle.body15RegularTextPrimary,
                    rightText: '${convertedAmount}K',
                    rightTextStyle: AppStyle.heading18SemiBoldPrimary,
                  );
                },
              ),
              SizedBox(height: AppSizes.height.h16),
              RequiredTextField(
                labelText: 'Nhập Tài khoản thụ hưởng',
                hintText: 'Nhập Số tài khoản',
                controller: _accountNumberController,
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              SizedBox(height: AppSizes.height.h16),
              RequiredTextField(
                labelText: 'Nhập Ngân hàng thụ hưởng',
                hintText: 'Nhập Ngân hàng hưởng thụ',
                validator: (value) =>
                    ValidateUtils.validateRequired(value, 'ngân hàng'),
                controller: _bankNameController,
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Gửi yêu cầu rút điểm',
          onPressed: onTapWithDraw,
        ),
      ),
    );
  }
}
