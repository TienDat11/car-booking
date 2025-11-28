// Flutter imports:
import 'package:carbooking/core/network/remote_config.dart';
import 'package:carbooking/core/utils/point_utils.dart';
import 'package:carbooking/domain/entities/payment-info/payment_info_entity.dart';
import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_images.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/success_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';

part 'ride_point_add_success_screen_mixin.dart';

@RoutePage()
class RidePointAddSuccessScreen extends StatefulWidget {
  const RidePointAddSuccessScreen(
      {super.key, required this.transactionEntity, this.paymentInfo});
  final TransactionEntity transactionEntity;
  final List<PaymentInfoEntity>? paymentInfo;

  @override
  State<RidePointAddSuccessScreen> createState() =>
      _RidePointAddSuccessScreenState();
}

class _RidePointAddSuccessScreenState extends State<RidePointAddSuccessScreen>
    with RidePointAddSuccessScreenMixin {
  @override
  Widget build(BuildContext context) {
    final payment = widget.paymentInfo?.first;

    return BaseView(
      body: ListView(
        padding: EdgeInsets.symmetric(
                horizontal: AppSizes.width.w16, vertical: AppSizes.height.h24)
            .copyWith(
                top: MediaQuery.of(context).padding.top + AppSizes.height.h39),
        children: [
          SuccessWidget(
            title: 'Yêu cầu thành công!',
            content: 'Admin sẽ thực hiện yêu cầu của bạn trong 24h.',
          ),
          CustomDivider(height: AppSizes.height.h48),
          TextRowSpaceWidget(
            leftText: 'Quy đổi điểm',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightText:
                '${PointUtils.pointsToAmount(widget.transactionEntity.point)}K',
            rightTextStyle: AppStyle.heading18SemiBoldPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Tên người nhận',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightText: payment?.accountHolderName,
            rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Tài khoản nhận',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightText: payment?.accountNumber,
            rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Ngân hàng',
            leftTextStyle: AppStyle.body15RegularTextPrimary,
            rightText: 'Ngân hàng ${payment?.bankName}',
            rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          CustomText('Mã QR', style: AppStyle.body15RegularTextPrimary),
          SizedBox(height: AppSizes.height.h16),
          _buildQrCode(payment?.qrCode)
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Trở về ví điểm',
          backgroundColor: AppColor.neutral900,
          onPressed: () {
            context.router
                .replaceAll([MainRoute(), RidePointRoute(showback: true)]);
          },
        ),
      ),
    );
  }

  Widget _buildQrCode(String? qrCode) {
    final String baseUrl = RemoteConfig.kBaseURL;

    if (qrCode == null || qrCode.isEmpty) {
      return const Center(
        child: CustomText(
          'Không có mã QR',
        ),
      );
    }

    final String url =
        qrCode.startsWith('http') ? qrCode : '$baseUrl/payment-info/$qrCode';

    return Center(
      child: GestureDetector(
        onTap: () => context.router.push(FullImageRoute(imageUrl: url)),
        child: Image.network(
          url,
          width: 238.w,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return const SizedBox(
              width: 50,
              height: 50,
              child: CircularProgressIndicator(strokeWidth: 2),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return const Icon(
              Icons.broken_image,
              color: Colors.grey,
              size: 60,
            );
          },
        ),
      ),
    );
  }
}
