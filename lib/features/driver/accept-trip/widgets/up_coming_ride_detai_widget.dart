import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/core/utils/price_ultis.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/custom_timer_badge.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:carbooking/features/driver/accept-trip/bloc/accept_trip_bloc.dart';
import 'package:flutter/material.dart';

class UpComingRideDetaiWidget extends StatelessWidget {
  const UpComingRideDetaiWidget({
    super.key,
    required this.state,
    required this.onContactPressed,
    required this.onCancelPressed,
    required this.onArrivedPressed,
    this.initialDuration = const Duration(minutes: 2),
  });

  final AcceptTripState state;

  /// Sự kiện khi nhấn nút "Liên hệ khách đi"
  final void Function()? onContactPressed;

  /// Sự kiện khi nhấn nút "Hủy cuốc"
  final void Function()? onCancelPressed;

  /// Sự kiện khi nhấn nút "Đã đến"
  final void Function()? onArrivedPressed;
  final Duration initialDuration;
  @override
  Widget build(BuildContext context) {
    final trip = state.currentTripData;
    final isTour = trip?.type == TripType.TOUR;

    return Column(
      children: [
        CustomSmallAppbar(
          title: 'Thông tin cuốc xe',
          onBack: () => {
            if (Navigator.of(context).canPop()) {Navigator.of(context).pop()}
          },
        ),
        Expanded(
          child: ListView(
            padding: AppPadding.viewPaddingHori16Veti24,
            shrinkWrap: true,
            children: [
              Center(
                  child: CustomTimerBadge(
                initialDuration: initialDuration,
                backgroundColor: initialDuration.inMicroseconds <= 5
                    ? AppColor.accentAlert
                    : AppColor.neutral900,
                onTimerEnd: () {},
              )),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Hình thức chuyến',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: trip?.type.title,
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Loại xe',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: trip?.vehicleType.title,
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              CustomDivider(height: AppSizes.height.h32),
              TextRowSpaceWidget(
                leftText: 'Thời gian đón khách',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: DatetimeUtils.formatDateTime(trip?.timePickUp),
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              if (isTour) ...[
                SizedBox(height: AppSizes.height.h16),
                TextRowSpaceWidget(
                  leftText: 'Số ngày thuê',
                  leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                  rightText: '${trip?.duration.toString()} ngày',
                  rightTextStyle: AppStyle.body15RegularTextPrimary,
                ),
                SizedBox(height: AppSizes.height.h16),
                TextRowSpaceWidget(
                  leftText: 'Thời gian thuê',
                  leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                  rightText:
                      '${DatetimeUtils.formatDate(trip?.dateStart)} - ${DatetimeUtils.formatDate(trip?.dateEnd)}',
                  rightTextStyle: AppStyle.body15RegularTextPrimary,
                ),
              ],
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Số điện thoại khách đi',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText:
                    '${DatetimeUtils.formatDate(trip?.dateStart)} - ${DatetimeUtils.formatDate(trip?.dateEnd)}',
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              if (isTour)
                PickupDropoffWidget(
                  pickupAddress: trip?.pickupLocation.address,
                  dropoffAddress:
                      '${trip?.dropoffLocation.name} - ${trip?.dropoffLocation.province}',
                )
              else
                PickupDropoffWidget(
                  pickupAddress: trip?.pickupLocation.address,
                  dropoffName: '${trip?.dropoffLocation.name}',
                  dropoffAddress: trip?.dropoffLocation.address,
                ),
              CustomDivider(height: AppSizes.height.h32),
              TextRowSpaceWidget(
                leftText: 'Giá thu khách',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: formatCurrency(trip?.customerPrice ?? 0),
                rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Điểm thưởng',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: '-${trip?.point.toString()} điểm',
                rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
              ),
            ],
          ),
        ),
        CustomBottomBar(
          child: Column(
            spacing: AppSizes.height.h16,
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomButton(
                text: 'Liên hệ khách đi',
                icon: AppSvgs.callIcSvg,
                backgroundColor: AppColor.neutral900,
                onPressed: onContactPressed,
              ),
              Row(
                spacing: AppSizes.width.w16,
                children: [
                  Expanded(
                    flex: 114,
                    child: CustomOutlinedButton(
                      text: 'Hủy cuốc',
                      foregroundColor: AppColor.accentAlert,
                      onPressed: onCancelPressed,
                    ),
                  ),
                  Expanded(
                    flex: 228,
                    child: CustomButton(
                      text: 'Đã đến',
                      onPressed: onArrivedPressed,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}
