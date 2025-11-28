// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/data/request/wallet-point/deposit_body.dart';
import 'package:carbooking/features/common/ride-point/bloc/ride_point_bloc.dart';
import 'package:carbooking/features/driver/ride-point-add/bloc/ride_point_add_bloc.dart';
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
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'ride_point_add_screen_mixin.dart';

@RoutePage()
class RidePointAddScreen extends StatefulWidget {
  final int point;

  const RidePointAddScreen({super.key, required this.point});

  @override
  State<RidePointAddScreen> createState() => _RidePointAddScreenState();
}

class _RidePointAddScreenState extends State<RidePointAddScreen>
    with RidePointAddScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomSmallAppbar(title: 'Yêu cầu nạp điểm vào Ví'),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: AppPadding.viewPaddingHori16Veti24,
          children: [
            TextRowSpaceWidget(
              leftText: 'Số điểm hiện có',
              leftTextStyle: AppStyle.body15RegularTextPrimary,
              rightText: '${widget.point} điểm',
              rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
            ),
            SizedBox(height: AppSizes.height.h16),
            RequiredTextField(
              labelText: 'Nhập số điểm cần nạp',
              textInputType: TextInputType.number,
              hintText: 'Nhập số điểm',
              guidanceMessage: '1 điểm tương đương với 1K',
              validator: (value) =>
                  ValidateUtils.validateRequired(value, 'số điểm'),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              onChanged: (value) {
                if (value.isNotEmpty) {
                  int point = int.parse(value);
                  _bloc.add(RidePointAddEvent.convertedAmount(point));
                } else {
                  _bloc.add(const RidePointAddEvent.convertedAmount(0));
                }
              },
              controller: _pointController,
            ),
            SizedBox(height: AppSizes.height.h16),
            BlocSelector<RidePointAddBloc, RidePointAddState, int>(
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
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Tiếp tục',
          onPressed: onSubmit,
        ),
      ),
    );
  }
}
