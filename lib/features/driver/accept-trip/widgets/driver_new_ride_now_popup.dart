// ignore_for_file: public_member_api_docs, sort_constructors_first

// Flutter imports:
import 'package:flutter/widgets.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/features/driver/accept-trip/bloc/accept_trip_bloc.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/common/single_location_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';

class DriverNewRideNowPopup extends StatelessWidget {
  final void Function()? onSkipTrip;
  final void Function()? onAcceptTrip;
  final String title;
  final String address;
  final String vehicleType;
  final String pointDeduction;
  const DriverNewRideNowPopup({
    super.key,
    this.onSkipTrip,
    this.onAcceptTrip,
    required this.title,
    required this.address,
    required this.vehicleType,
    required this.pointDeduction,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomText('CUỐC XE MỚI', style: AppStyle.heading20BoldTextPrimary),
        SizedBox(height: AppSizes.height.h16),
        SingleLocationWidget(
          title: title,
          address: address,
        ),
        CustomDivider(height: AppSizes.height.h32),
        TextRowSpaceWidget(
          leftText: 'Loại xe',
          leftTextStyle: AppStyle.heading15SemiBoldSecondary,
          rightText: vehicleType,
          rightTextStyle: AppStyle.body15RegularTextPrimary,
        ),
        SizedBox(height: AppSizes.height.h16),
        TextRowSpaceWidget(
          leftText: 'Điểm khấu trừ',
          leftTextStyle: AppStyle.heading15SemiBoldSecondary,
          rightText: pointDeduction,
          rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
        ),
        SizedBox(height: AppSizes.height.h16),
        Row(
          children: [
            Flexible(
                child: CustomOutlinedButton(
              text: 'Từ chối',
              onPressed: onSkipTrip,
            )),
            SizedBox(width: AppSizes.width.w16),
            Flexible(
                child: CustomButton(
              text: 'Nhận cuốc',
              onPressed: onAcceptTrip
              // bloc.add(AcceptTripEvent.acceptTripRequest());
              ,
            ))
          ],
        )
      ],
    );
  }
}
