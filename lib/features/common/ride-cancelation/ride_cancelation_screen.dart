// Flutter imports:
import 'package:carbooking/core/extensions/build_context_extension.dart';
import 'package:carbooking/core/widgets/common/custom_single_location.dart';
import 'package:carbooking/data/model/trip/trip_detail_model.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';
import 'package:carbooking/domain/enums/cancel_reason_type.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/features/common/ride-cancelation/bloc/ride_cancelation_bloc.dart';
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
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/radio/radio_title.dart';
import 'package:carbooking/core/widgets/status/status_widget.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';

@RoutePage()
class RideCancelationScreen extends StatefulWidget {
  final String tripId;
  const RideCancelationScreen({super.key, required this.tripId});

  @override
  State<RideCancelationScreen> createState() => _RideCancelationScreenState();
}

class _RideCancelationScreenState extends State<RideCancelationScreen> {
  late RideCancelationBloc _bloc;

  List<CancelReasonType> _getReasons(BuildContext context) {
    if (context.isDriver) {
      return [
        CancelReasonType.CUSTOMER_CANCEL,
        CancelReasonType.NO_CONTACT_CUSTOMER,
        CancelReasonType.DRIVER_CANCEL,
        CancelReasonType.APP_ERROR,
      ];
    } else if (context.isPartner) {
      return [
        CancelReasonType.CUSTOMER_CANCEL,
        CancelReasonType.WRONG_TRIP_INFO,
        CancelReasonType.APP_ERROR,
      ];
    }
    // fallback: hiển thị tất cả
    return CancelReasonType.values;
  }

  @override
  void initState() {
    _bloc = di.get<RideCancelationBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(RideCancelationEvent.initial(widget.tripId));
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
      appBar: CustomSmallAppbar(title: 'Xác nhận huỷ chuyến'),
      body: BlocSelector<RideCancelationBloc, RideCancelationState,
          TripDetailEntity?>(
        selector: (state) => state.tripDetail,
        builder: (context, tripDetail) {
          final reasons = _getReasons(context);
          final tripType = TripType.fromValue(tripDetail?.type);
          return ListView(
            padding: AppPadding.viewPaddingHori16Veti24,
            children: [
              if (tripType == TripType.AIRPORT || tripType == TripType.INSTANT)
                PickupDropoffWidget(
                  pickupAddress: tripDetail?.pickupLocation.address,
                  dropoffName: tripDetail?.dropoffLocation.name,
                  dropoffAddress: tripDetail?.dropoffLocation.address,
                ),
              if (tripType == TripType.TOUR)
                CustomSingleLocation(
                  title: 'Điểm đón',
                  address: tripDetail?.pickupLocation.address ?? '',
                ),

              CustomDivider(height: AppSizes.height.h32),
              TextRowSpaceWidget(
                leftText: 'Trạng thái thực hiện',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightWidget: StatusWidget(
                  statusType: TripStatus.fromValue(tripDetail?.status),
                ),
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Mã đơn hàng',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: tripDetail?.code,
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              CustomText(
                'Lý do huỷ cuốc',
                style: AppStyle.heading15SemiBoldSecondary,
              ),
              SizedBox(height: AppSizes.height.h16),

              // render theo role
              ...reasons.map((e) => InkWell(
                    onTap: () =>
                        _bloc.add(RideCancelationEvent.selectCancelReason(e)),
                    child: BlocSelector<RideCancelationBloc,
                        RideCancelationState, CancelReasonType>(
                      selector: (state) => state.cancelReason,
                      builder: (context, cancelReason) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizes.width.w12,
                            vertical: AppSizes.height.h8,
                          ),
                          child: Row(
                            children: [
                              CustomIcon(
                                path: cancelReason == e
                                    ? AppSvgs.radioSelectedSvg
                                    : AppSvgs.radioUnselectedSvg,
                                size: AppSizes.square.r24,
                              ),
                              SizedBox(width: AppSizes.width.w12),
                              Text(
                                e.title,
                                style: AppStyle.heading15SemiBoldTextPrimary,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  )),
            ],
          );
        },
      ),
      bottomNavigationBar: CustomBottomBar(
        child: Column(
          children: [
            CustomButton(
              text: 'Xác nhận huỷ chuyến',
              onPressed: () {
                _bloc.add(RideCancelationEvent.cancelTripConfirm());
              },
            ),
            SizedBox(height: AppSizes.height.h16),
            CustomOutlinedButton(
              text: 'Giữ chuyến',
              onPressed: () {
                context.pop();
              },
            )
          ],
        ),
      ),
    );
  }
}
