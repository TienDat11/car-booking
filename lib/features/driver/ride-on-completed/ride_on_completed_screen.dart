// Flutter imports:
import 'package:carbooking/core/constants/constants.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';

@RoutePage()
class RideOnCompletedScreen extends StatefulWidget {
  final SocketCurrentTripEntity? currentTrip;

  const RideOnCompletedScreen({super.key, this.currentTrip});

  @override
  State<RideOnCompletedScreen> createState() => _RideOnCompletedScreenState();
}

class _RideOnCompletedScreenState extends State<RideOnCompletedScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      appBar: CustomSmallAppbar(title: 'Hoàn thành chuyến đi'),
      body: ListView(
        padding: AppPadding.viewPaddingHori16Veti24,
        children: [
          TextRowSpaceWidget(
            leftText: 'Số điện thoại khách đi',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightText: widget.currentTrip?.phoneCustomer ?? Constants.kEmpty,
            rightTextStyle: AppStyle.body15RegularTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Thời gian đón khách',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightText:
                DatetimeUtils.formatDateTime(widget.currentTrip?.dateStart),
            rightTextStyle: AppStyle.body15RegularTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Thời gian trả khách',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightText:
                DatetimeUtils.formatDateTime(widget.currentTrip?.updatedAt),
            rightTextStyle: AppStyle.body15RegularTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          PickupDropoffWidget(
              pickupAddress: widget.currentTrip?.pickupLocation.address ??
                  Constants.kEmpty,
              dropoffName:
                  widget.currentTrip?.dropoffLocation.name ?? Constants.kEmpty,
              dropoffAddress: widget.currentTrip?.dropoffLocation.address ??
                  Constants.kEmpty)
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        child: Column(
          children: [
            CustomButton(
              text: 'Trở về Trang chủ',
              backgroundColor: AppColor.neutral900,
              onPressed: onBackToHome,
            ),
            SizedBox(height: AppSizes.height.h16),
            CustomOutlinedButton(
              text: 'Liên hệ Admin',
              icon: AppSvgs.adminHelpIc,
              onPressed: onContactAdmin,
            ),
          ],
        ),
      ),
    );
  }

  void onBackToHome() {
    context.router.popUntil((route) => route.isFirst);
  }

  void onContactAdmin() {}
}
