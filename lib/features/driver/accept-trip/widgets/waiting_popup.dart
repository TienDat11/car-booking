// ignore_for_file: public_member_api_docs, sort_constructors_first

// Flutter imports:
import 'package:carbooking/features/driver/accept-trip/widgets/call_button.dart';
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
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class WaitingPopup extends StatelessWidget {
  final void Function()? onCancelTrip;
  final void Function()? onProgress;
  final String locationTitle;
  final String locationAddress;
  final String customerPhoneNumber;

  const WaitingPopup({
    super.key,
    this.onCancelTrip,
    this.onProgress,
    required this.locationTitle,
    required this.locationAddress,
    required this.customerPhoneNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    'Số điện thoại khách đi',
                    style: AppStyle.heading15SemiBoldSecondary,
                  ),
                  SizedBox(height: AppSizes.height.h4),
                  CustomText(customerPhoneNumber,
                      style: AppStyle.heading18SemiBoldTextPrimary)
                ],
              ),
            ),
            SizedBox(width: AppSizes.width.w12),
            CallButton(
              phoneNumber: customerPhoneNumber,
            )
          ],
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
                text: 'Đã đón khách',
                onPressed: onProgress,
              ),
            ),
          ],
        )
      ],
    );
  }
}
