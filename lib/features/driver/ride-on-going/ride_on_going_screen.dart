// Flutter imports:
import 'package:carbooking/core/constants/constants.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/utils/price_ultis.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:carbooking/features/driver/accept-trip/widgets/map_launcher_button.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/features/driver/ride-on-going/bloc/ride_on_going_bloc.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class RideOnGoingScreen extends StatefulWidget {
  final SocketCurrentTripEntity currentTripData;
  const RideOnGoingScreen({super.key, required this.currentTripData});

  @override
  State<RideOnGoingScreen> createState() => _RideOnGoingScreenState();
}

class _RideOnGoingScreenState extends State<RideOnGoingScreen> {
  late RideOnGoingBloc _bloc;
  @override
  void initState() {
    _bloc = di.get<RideOnGoingBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(RideOnGoingEvent.initial(widget.currentTripData));
    });
    super.initState();
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomSmallAppbar(
        title: 'Chuyến đi đang thực hiện',
        onBack: () {
          context.router.pop<bool>(true);
        },
      ),
      body: BlocConsumer<RideOnGoingBloc, RideOnGoingState>(
        listener: (context, state) {
          if (state.currentTrip != null &&
              state.currentTrip!.status == TripStatus.completed) {
            context.router
                .push(RideOnCompletedRoute(currentTrip: state.currentTrip!));
          }
        },
        builder: (context, state) {
          final instant = state.currentTrip?.type == TripType.INSTANT;
          return ListView(
            padding: AppPadding.viewPaddingHori16Veti24,
            children: [
              if (!instant) ...[
                CustomText('Giá thu khách',
                    textAlign: TextAlign.center,
                    style: AppStyle.heading15SemiBoldSecondary),
                SizedBox(height: AppSizes.height.h4),
                CustomText(
                    formatCurrency(state.currentTrip?.customerPrice ?? 0),
                    textAlign: TextAlign.center,
                    style: AppStyle.k32BoldTextAccent),
                SizedBox(height: AppSizes.height.h16),
              ],
              TextRowSpaceWidget(
                leftText: 'Số điện thoại khách đi',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: state.currentTrip?.phoneCustomer ?? Constants.kEmpty,
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Thời gian đón khách',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: DatetimeUtils.formatDateTime(
                    state.currentTrip?.updatedAt ?? DateTime.now()),
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              PickupDropoffWidget(
                  pickupAddress: state.currentTrip?.pickupLocation.address ??
                      Constants.kEmpty,
                  dropoffName: state.currentTrip?.dropoffLocation.name ??
                      Constants.kEmpty,
                  dropoffAddress: state.currentTrip?.dropoffLocation.address ??
                      Constants.kEmpty)
            ],
          );
        },
      ),
      bottomNavigationBar: CustomBottomBar(
        child: Column(
          children: [
            CustomButton(
              text: 'Đã trả khách',
              onPressed: () {
                // cập nhật trạng thái cuốc hoàn thành(Đã trả khách là completed)
                final tripId = _bloc.state.currentTrip?.id;
                _bloc.add(RideOnGoingEvent.updateTripStatus(
                    TripStatus.completed, tripId));
              },
            ),
            SizedBox(height: AppSizes.height.h16),
            CustomButton(
              text: 'Trở về Trang chủ',
              backgroundColor: AppColor.neutral900,
              onPressed: () {
                context.router.pop<bool>(true);
              },
            ),
          ],
        ),
      ),
    );
  }
}
