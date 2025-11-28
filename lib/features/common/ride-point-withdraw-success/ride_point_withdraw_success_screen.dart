// Flutter imports:
import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/success_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';

part 'ride_point_withdraw_success_screen_mixin.dart';

@RoutePage()
class RidePointWithdrawSuccessScreen extends StatefulWidget {
  const RidePointWithdrawSuccessScreen(
      {super.key, required this.transactionDetailEntity});
  final TransactionEntity transactionDetailEntity;

  @override
  State<RidePointWithdrawSuccessScreen> createState() =>
      _RidePointWithdrawSuccessScreenState();
}

class _RidePointWithdrawSuccessScreenState
    extends State<RidePointWithdrawSuccessScreen>
    with RidePointWithdrawSuccessScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.width.w16,
        ).copyWith(
            top: MediaQuery.of(context).padding.top + AppSizes.height.h39),
        children: [
          SuccessWidget(
              title: 'Yêu cầu thành công!',
              content:
                  'Yêu cầu rút điểm của bạn đã được gửi và đang được xét duyệt bởi Admin Connect. Admin sẽ thực hiện yêu cầu của bạn trong 24h.'),
          CustomDivider(
            height: AppSizes.height.h48,
          ),
          TextRowSpaceWidget(
            leftText: 'Số điểm yêu cầu rút',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightText: '${widget.transactionDetailEntity.point} điểm',
            rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Quy đổi điểm',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightText: widget.transactionDetailEntity.point == 0
                ? '0 đ'
                : '${widget.transactionDetailEntity.point}k',
            rightTextStyle: AppStyle.heading16SemiBoldPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Tài khoản thụ hưởng',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightWidget: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${widget.transactionDetailEntity.withdrawInfo?.accountNumber}',
                  style: AppStyle.heading15SemiBoldTextPrimary,
                ),
                Text(
                  'Ngân hàng ${widget.transactionDetailEntity.withdrawInfo?.bankName}',
                  style: AppStyle.heading15SemiBoldTextPrimary,
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Trở về ví điểm',
          backgroundColor: AppColor.neutral900,
          onPressed: onTapbackWallet,
        ),
      ),
    );
  }

  @override
  void onTapbackWallet() {
    context.router.replaceAll([MainRoute(), RidePointRoute(showback: true)]);
  }
}
