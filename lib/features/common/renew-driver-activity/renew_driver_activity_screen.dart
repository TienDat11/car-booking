// Flutter imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/widgets/error/input_error.dart';
import 'package:carbooking/data/request/renew_activity_body.dart';
import 'package:carbooking/domain/entities/wallet/wallet_entity.dart';
import 'package:carbooking/domain/enums/subscription_type.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/features/common/renew-driver-activity/bloc/renew_driver_activity_bloc.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/radio/radio_title.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';

part 'renew_driver_activity_screen_mixin.dart';

@RoutePage()
class RenewDriverActivityScreen extends StatefulWidget {
  const RenewDriverActivityScreen({super.key});

  @override
  State<RenewDriverActivityScreen> createState() =>
      _RenewDriverActivityScreenState();
}

class _RenewDriverActivityScreenState extends State<RenewDriverActivityScreen>
    with RenewDriverActivityScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomSmallAppbar(title: 'Gia hạn hoạt động'),
      body: BlocBuilder<RenewDriverActivityBloc, RenewDriverActivityState>(
        builder: (context, state) {
          return ListView(
            padding: AppPadding.viewPaddingHori16Veti24,
            children: [
              TextRowSpaceWidget(
                leftText: 'Số điểm hiện có',
                leftTextStyle: AppStyle.body15RegularTextPrimary,
                rightText: '${state.wallet?.point.toString() ?? 0} điểm',
                rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              CustomText('Gia hạn hoạt động',
                  style: AppStyle.body15RegularTextPrimary),
              SizedBox(height: AppSizes.height.h16),
              RadioTitle(
                space: AppSizes.width.w8,
                title:
                    'Gói ngày - ${state.subscriptionPrice?.daily ?? 0} điểm/Ngày',
                textStyle: AppStyle.body15RegularTextPrimary,
                isSelected: state.selectedPackageIndex == 0,
                onTap: () {
                  _bloc.add(const SelectPackageEvent(0));
                },
              ),
              if (state.selectedPackageIndex == 0 &&
                  state.errorMessage.isNotEmpty == true) ...[
                SizedBox(height: AppSizes.height.h4),
                InputError(
                    message:
                        'Không đủ điểm trong Ví điểm để gia hạn hoạt động theo ngày. Nạp điểm ngay!'),
              ],
              SizedBox(height: AppSizes.height.h16),
              RadioTitle(
                space: AppSizes.width.w8,
                title:
                    'Gói tháng - ${state.subscriptionPrice?.monthly ?? 0} điểm/30 Ngày',
                textStyle: AppStyle.body15RegularTextPrimary,
                isSelected: state.selectedPackageIndex == 1,
                onTap: () {
                  _bloc.add(const SelectPackageEvent(1));
                },
              ),
              if (state.selectedPackageIndex == 1 &&
                  state.errorMessage.isNotEmpty == true) ...[
                SizedBox(height: AppSizes.height.h4),
                InputError(
                    message:
                        'Không đủ điểm trong Ví điểm để gia hạn hoạt động theo tháng. Nạp điểm ngay!'),
              ],
            ],
          );
        },
      ),
      bottomNavigationBar:
          BlocBuilder<RenewDriverActivityBloc, RenewDriverActivityState>(
        builder: (context, state) {
          final hasError = state.errorMessage.isNotEmpty;

          return CustomBottomBar(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!hasError) ...[
                  Row(
                    children: [
                      SizedBox(
                        width: 36,
                        height: 24,
                        child: FittedBox(
                          fit: BoxFit.fill,
                          child: Switch(
                            value: state.isAutoRenew,
                            activeColor: Colors.white,
                            activeTrackColor: AppColor.primary,
                            inactiveThumbColor:
                                Colors.white,
                            inactiveTrackColor:
                                AppColor.neutral200,
                            trackOutlineColor: WidgetStateProperty.all(
                                Colors.transparent),
                            materialTapTargetSize: MaterialTapTargetSize
                                .shrinkWrap,
                            onChanged: (_) =>
                                _bloc.add(const ToggleAutoRenewEvent()),
                          ),
                        ),
                      ),
                      SizedBox(width: AppSizes.width.w4),
                      Expanded(
                        child: CustomText(
                          'Cho phép tự động gia hạn hoạt động',
                          style: AppStyle.body15RegularTextPrimary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSizes.height.h16),
                ],
                CustomButton(
                  text: hasError ? 'Nạp điểm' : 'Đăng ký Gia hạn hoạt động',
                  onPressed: hasError
                      ? () => onTapDepositPoint(state.wallet?.point ?? 0)
                      : onTapRenewActivity,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
