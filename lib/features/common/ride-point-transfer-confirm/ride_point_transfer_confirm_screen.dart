// ignore_for_file: public_member_api_docs, sort_constructors_first
// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/data/request/wallet-point/transfer_body.dart';
import 'package:carbooking/features/common/ride-point-transfer-confirm/bloc/ride_point_transfer_confirm_bloc.dart';
import 'package:carbooking/features/driver/ride-confirmation/bloc/ride_confirmation_bloc.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:flutter/material.dart';

import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';  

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
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'ride_point_transfer_confirm_screen_mixin.dart';

@RoutePage()
class RidePointTransferConfirmScreen extends StatefulWidget {
  final int point;
  const RidePointTransferConfirmScreen({
    super.key,
    this.transferBody,
    required this.point,
  });
  final TransferBody? transferBody;

  @override
  State<RidePointTransferConfirmScreen> createState() =>
      _RidePointTransferConfirmScreenState();
}

class _RidePointTransferConfirmScreenState
    extends State<RidePointTransferConfirmScreen>
    with RidePointTransferConfirmScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomSmallAppbar(title: 'Xác nhận chuyển điểm'),
      body: BlocListener<RidePointTransferConfirmBloc,
          RidePointTransferConfirmState>(
        listener: (context, state) {
       
        },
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
            TextRowSpaceWidget(
              leftText: 'Người nhận',
              leftTextStyle: AppStyle.body15RegularTextPrimary,
              rightText: widget.transferBody?.nameAccept ?? '--:--',
              rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
            ),
            SizedBox(height: AppSizes.height.h16),
            TextRowSpaceWidget(
              leftText: 'Mã tài khoản người nhận',
              leftTextStyle: AppStyle.body15RegularTextPrimary,
              rightText: widget.transferBody?.phone ?? '--:--',
              rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
            ),
            SizedBox(height: AppSizes.height.h16),
            TextRowSpaceWidget(
              leftText: 'Số điểm cần chuyển',
              leftTextStyle: AppStyle.body15RegularTextPrimary,
              rightText: '${widget.transferBody?.point.toString()} điểm',
              rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
            ),
            SizedBox(height: AppSizes.height.h16),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Xác nhận',
          onPressed: onTapConfirm,
        ),
      ),
    );
  }
}
