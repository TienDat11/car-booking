// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/network/remote_config.dart';
import 'package:carbooking/core/utils/point_utils.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/data/request/wallet-point/deposit_body.dart';
import 'package:carbooking/domain/entities/payment-info/payment_info_entity.dart';
import 'package:carbooking/features/driver/ride-point-add-comfirm/bloc/ride_point_add_comfirm_bloc.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_images.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';

part 'ride_point_add_comfirm_screen_mixin.dart';

@RoutePage()
class RidePointAddComfirmScreen extends StatefulWidget {
  const RidePointAddComfirmScreen({super.key, required this.point});
  final int point;

  @override
  State<RidePointAddComfirmScreen> createState() =>
      _RidePointAddComfirmScreenState();
}

class _RidePointAddComfirmScreenState extends State<RidePointAddComfirmScreen>
    with RidePointAddComfirmScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomSmallAppbar(title: 'Yêu cầu nạp điểm vào Ví'),
      body: BlocConsumer<RidePointAddComfirmBloc, RidePointAddComfirmState>(
        listener: (context, state) {
          if (!state.errorMessage.isNullOrEmpty) {
            AppDialog.showError(context, messageError: state.errorMessage!);
          }
        },
        builder: (context, state) {
          final paymentInfo = state.paymentInfo?.first;
          return ListView(
            padding: AppPadding.viewPaddingHori16Veti24,
            children: [
              CustomText(
                'Vui lòng chuyển khoản tới tài khoản Admin dưới đây để nạp điểm vào Ví. Admin sẽ xác nhận nạp điểm trong 24h.',
                style: AppStyle.body15RegularTextPrimary,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Số điểm cần nạp',
                leftTextStyle: AppStyle.body15RegularTextPrimary,
                rightText: '${widget.point} điểm',
                rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Quy đổi điểm',
                leftTextStyle: AppStyle.body15RegularTextPrimary,
                rightText: '${PointUtils.pointsToAmount(widget.point)}K',
                rightTextStyle: AppStyle.heading18SemiBoldPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Tên người nhận',
                leftTextStyle: AppStyle.body15RegularTextPrimary,
                rightText: paymentInfo?.accountHolderName ?? '',
                rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Tài khoản nhận',
                leftTextStyle: AppStyle.body15RegularTextPrimary,
                rightText: paymentInfo?.accountNumber ?? '',
                rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Ngân hàng',
                leftTextStyle: AppStyle.body15RegularTextPrimary,
                rightText: 'Ngân hàng ${paymentInfo?.bankName}',
                rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              CustomText('Mã QR', style: AppStyle.body15RegularTextPrimary),
              SizedBox(height: AppSizes.height.h16),
              _buildQrCode(paymentInfo?.qrCode),
            ],
          );
        },
      ),
      bottomNavigationBar: CustomBottomBar(
        child: CustomButton(
          text: 'Gửi yêu cầu nạp điểm',
          onPressed: onSubmit,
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
