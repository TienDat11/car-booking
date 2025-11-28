// Flutter imports:
import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/success_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';

part 'ride_point_transfer_success_screen_mixin.dart';

@RoutePage()
class RidePointTransferSuccessScreen extends StatefulWidget {
  const RidePointTransferSuccessScreen(
      {super.key, required this.transactionEntity});
  final TransactionEntity transactionEntity;

  @override
  State<RidePointTransferSuccessScreen> createState() =>
      _RidePointTransferSuccessScreenState();
}

class _RidePointTransferSuccessScreenState
    extends State<RidePointTransferSuccessScreen>
    with RidePointTransferSuccessScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      body: ListView(
        padding: EdgeInsets.symmetric(
                horizontal: AppSizes.width.w16, vertical: AppSizes.height.h24)
            .copyWith(
                top: MediaQuery.of(context).padding.top + AppSizes.height.h24),
        children: [
          SuccessWidget(
              title: 'Giao dịch thành công!',
              content: 'Đã chuyển điểm thành công đến Ví điểm của người nhận.'),
          CustomDivider(height: AppSizes.height.h48),
          TextRowSpaceWidget(
            leftText: 'Số điểm chuyển',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightText: '${widget.transactionEntity.point.toString()} điểm',
            rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Người nhận',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightText:
                widget.transactionEntity.transferInfo?.receiverName ?? '',
            rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Mã tài khoản người nhận',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightText:
                widget.transactionEntity.transferInfo?.receiverAccountNumber ??
                    '',
            rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Trờ về Ví điểm',
          onPressed: onBackToWallet,
        ),
      ),
    );
  }

  @override
  void onBackToWallet() {
    context.router.pop(true); // trả về flag reload
  }
}
