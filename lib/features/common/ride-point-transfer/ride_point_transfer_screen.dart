import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/data/request/wallet-point/transfer_body.dart';
import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';
import 'package:carbooking/features/common/ride-point-transfer/bloc/ride_point_transfer_bloc.dart';
import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/custom-text-field/required_text_field.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'ride_point_transfer_screen_mixin.dart';

@RoutePage()
class RidePointTransferScreen extends StatefulWidget {
  final int point;

  const RidePointTransferScreen({super.key, required this.point});

  @override
  State<RidePointTransferScreen> createState() =>
      _RidePointTransferScreenState();
}

class _RidePointTransferScreenState extends State<RidePointTransferScreen>
    with RidePointTransferScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomSmallAppbar(title: 'Chuyển điểm'),
      body: BlocConsumer<RidePointTransferBloc, RidePointTransferState>(
        listener: (context, state) {
          // 🔹 Cập nhật _receiverName mỗi khi state thay đổi
          _receiverName = state.receiverName;
        },
        builder: (context, state) {
          return Form(
            key: _formKey,
            child: ListView(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.width.w16,
                vertical: AppSizes.height.h24,
              ),
              children: [
                TextRowSpaceWidget(
                  leftText: 'Điểm hiện có',
                  leftTextStyle: AppStyle.body15RegularTextPrimary,
                  rightText: '${widget.point} điểm',
                  rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
                ),
                SizedBox(height: AppSizes.height.h16),

                // Nhập SĐT người nhận
                RequiredTextField(
                  labelText: 'Mã tài khoản người nhận (Số điện thoại)',
                  hintText: 'Nhập số điện thoại người nhận',
                  controller: _receiverPhoneController,
                  textInputType: TextInputType.phone,
                  validator: ValidateUtils.validatePhoneNumber,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  onChanged: (value) {
                    _bloc.add(RidePointTransferEvent.onFindUsername(value));
                  },
                ),

                // Hiển thị progress khi đang tìm
                if (state.isFindingUsername)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: LinearProgressIndicator(),
                  ),

                // Nếu đã có tên người nhận
                if (state.receiverName.isNotEmpty) ...[
                  SizedBox(height: AppSizes.height.h8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        'Tên người nhận:',
                      ),
                      CustomText(
                        state.receiverName.toUpperCase(),
                        style: AppStyle.heading15SemiBoldTextPrimary,
                      ),
                    ],
                  )
                ],

                // Nếu có lỗi (ví dụ: user not found)
                if (state.errorMessage?.isNotEmpty == true &&
                    state.receiverName.isEmpty) ...[
                  SizedBox(height: AppSizes.height.h8),
                  CustomText(
                    state.errorMessage!,
                    style: AppStyle.body15RegularSecondaryItalic.copyWith(
                      color: AppColor.accentAlert,
                    ),
                  ),
                ],

                SizedBox(height: AppSizes.height.h16),

                // Nhập số điểm cần chuyển
                RequiredTextField(
                  labelText: 'Nhập số điểm cần chuyển',
                  hintText: 'Nhập số điểm',
                  controller: _transferPointController,
                  validator: ValidateUtils.validatePoint,
                  textInputType: TextInputType.number,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  guidanceMessage: '1 điểm tương đương với 1K',
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Tiếp tục',
          onPressed: () => onTapContinue(widget.point),
        ),
      ),
    );
  }
}
