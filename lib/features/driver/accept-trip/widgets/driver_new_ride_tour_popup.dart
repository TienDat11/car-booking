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

class DriverNewRideTourPopup extends StatelessWidget {
  final void Function()? onRejectTrip;
  final void Function()? onAcceptTrip;
  const DriverNewRideTourPopup({
    super.key,
    this.onRejectTrip,
    this.onAcceptTrip,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomText('CUỐC XE THEO TOUR',
            style: AppStyle.heading20BoldTextPrimary),
        SizedBox(height: AppSizes.height.h16),
        SingleLocationWidget(
          title: 'Hi-Dragon Center',
          address:
              'Lô 22-23 B1.17 Khu TĐC Phước Lý, 2, Đinh Liệt, Hoà An, Cẩm Lệ, Đà Nẵng 550000, Vietnam',
        ),
        CustomDivider(height: AppSizes.height.h32),
        TextRowSpaceWidget(
          leftText: 'Loại xe',
          leftTextStyle: AppStyle.heading15SemiBoldSecondary,
          rightText: 'Xe 4 chỗ',
          rightTextStyle: AppStyle.body15RegularTextPrimary,
        ),
        SizedBox(height: AppSizes.height.h16),
        TextRowSpaceWidget(
          leftText: 'Điểm khấu trừ',
          leftTextStyle: AppStyle.heading15SemiBoldSecondary,
          rightText: '-15 điểm',
          rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
        ),
        SizedBox(height: AppSizes.height.h16),
        Row(
          children: [
            Flexible(
                child: CustomOutlinedButton(
              text: 'Từ chối',
              onPressed: onRejectTrip,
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
