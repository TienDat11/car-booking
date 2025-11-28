// ignore_for_file: public_member_api_docs, sort_constructors_first

// Flutter imports:
import 'package:auto_route/auto_route.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/features/driver/accept-trip/widgets/map_launcher_button.dart';
import 'package:carbooking/core/widgets/common/custom_timer_badge.dart';
import 'package:flutter/widgets.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import 'package:carbooking/features/driver/accept-trip/accept_trip_screen.dart';
import 'package:carbooking/features/driver/accept-trip/bloc/accept_trip_bloc.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/single_location_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class OnGoingPickupPopup extends StatelessWidget {
  final void Function()? onCancelTrip;
  final void Function()? onComing;
  final void Function()? onSendMessageToCustomer;
  final String locationTitle;
  final String locationAddress;
  final AcceptTripBloc bloc;

  const OnGoingPickupPopup(
      {super.key,
      this.onCancelTrip,
      this.onComing,
      this.onSendMessageToCustomer,
      required this.locationTitle,
      required this.locationAddress,
      required this.bloc});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTimerBadge(
          initialDuration: const Duration(minutes: 15), // thời lượng đếm ngược
          onTimerEnd: () {
            context.router.pop();
            ToastUtils.showError(
                'Cuốc đã bị hủy do bạn không đón khách đúng thời gian');
          },
        ),
        SizedBox(height: AppSizes.height.h16),
        Container(
          width: AppSizes.square.r24,
          height: AppSizes.square.r24,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColor.primary,
            shape: BoxShape.circle,
          ),
          child: CustomText(
            '1',
            style: AppStyle.heading15SemiBoldWhite,
          ),
        ),
        SizedBox(height: AppSizes.height.h4),
        CustomText(
          'ĐÓN KHÁCH',
          style: AppStyle.heading20BoldPrimary,
        ),
        SizedBox(height: AppSizes.height.h16),
        SingleLocationWidget(
          title: locationTitle,
          address: locationAddress,
        ),
        CustomDivider(height: AppSizes.height.h32),
        CustomButton(
          text: 'Nhắn cho người đặt cuốc',
          backgroundColor: AppColor.neutral900,
          icon: AppSvgs.chatSvg,
          onPressed: onSendMessageToCustomer,
        ),
        SizedBox(height: AppSizes.height.h16),
        Row(
          children: [
            Expanded(
              flex: 1,
              child: CustomOutlinedButton(
                text: 'Huỷ cuốc',
                foregroundColor: AppColor.accentAlert,
                onPressed: onCancelTrip,
              ),
            ),
            SizedBox(width: AppSizes.width.w16),
            Expanded(
              flex: 2,
              child: CustomButton(
                text: 'Đã đến',
                onPressed: onComing,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSizes.height.h16),
        MapLauncherButton(
          destinationLat:
              bloc.state.currentTripData!.pickupLocation.latLngEntity.lat,
          destinationLng:
              bloc.state.currentTripData!.pickupLocation.latLngEntity.lng,
        )
      ],
    );
  }
}
