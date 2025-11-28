import 'package:auto_route/auto_route.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/button/custom_back_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/features/common/driver-finding/bloc/driver_finding_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class DriverWaitingWidget extends StatelessWidget {
  const DriverWaitingWidget({
    super.key,
    required this.bloc,
    required this.state,
  });

  final DriverFindingBloc bloc;
  final DriverFindingState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // CustomText(
        //   'Connect đang tìm kiếm tài xế...',
        //   style: AppStyle.heading18SemiBoldTextPrimary,
        // tam thoi
        Stack(
          alignment: Alignment.center,
          children: [
            Center(
              child: CustomText(
                'Connect đang tìm kiếm tài xế...',
                style: AppStyle.heading18SemiBoldTextPrimary,
                textAlign: TextAlign.center,
              ),
            ),

            Align(
              alignment: Alignment.centerLeft,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => context.router.pop(),
                  borderRadius: BorderRadius.circular(100),
                  splashColor: Colors.white24,
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: AppSizes.height.h16),
        PickupDropoffWidget(
          pickupAddress: state.tripDetail?.pickupLocation.address,
          dropoffAddress: state.tripDetail?.dropoffLocation.address,
        ),
        SizedBox(height: AppSizes.height.h16),
        CustomOutlinedButton(
          text: 'Huỷ chuyến',
          foregroundColor: AppColor.accentAlert,
          onPressed: () => bloc.add(DriverFindingEvent.cancelTrip()),
        ),
      ],
    );
  }
}
