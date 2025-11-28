import 'package:auto_route/auto_route.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottom-sheet/app_bottom_sheet.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/dropdown/custom_dropdown.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/data/model/trip/socket_deposit_trip_model.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:carbooking/features/driver/available-deposit-trip/bloc/available_deposit_trip_bloc.dart';
import 'package:carbooking/features/driver/available-deposit-trip/widgets/trip_deposit_popup.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class AvailableDepositTripScreen extends StatefulWidget {
  const AvailableDepositTripScreen({super.key});

  @override
  State<AvailableDepositTripScreen> createState() =>
      _AvailableDepositTripScreenState();
}

class _AvailableDepositTripScreenState
    extends State<AvailableDepositTripScreen> {
  late AvailableDepositTripBloc _bloc;
  @override
  void initState() {
    _bloc = di.get();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const AvailableDepositTripEvent.initial());
    });
    super.initState();
  }

  @override
  dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
        appBar: CustomSmallAppbar(title: 'Cuốc xe đặt trước có thể nhận'),
        bloc: _bloc,
        body: BlocConsumer<AvailableDepositTripBloc, AvailableDepositTripState>(
          listener: (context, state) {
            // TODO: implement listener
          },
          builder: (context, state) {
            return Padding(
              padding: AppPadding.viewPaddingHori16Veti24,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomDropdown<TripType>(
                    value: state.tripType,
                    items: [TripType.NONE, TripType.AIRPORT, TripType.TOUR],
                    itemLabelBuilder: (item) => item.title,
                    onChanged: (value) {
                      if (value != null) {
                        _bloc.add(
                            AvailableDepositTripEvent.selectTripType(value));
                      }
                    },
                  ),
                  SizedBox(
                    height: AppSizes.height.h16,
                  ),
                  BlocSelector<AvailableDepositTripBloc,
                      AvailableDepositTripState, List<SocketDepositTripModel>>(
                    selector: (state) {
                      return state.listTripDeposit;
                    },
                    builder: (context, listTripDeposit) {
                      return Expanded(
                          child: ListView.separated(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12.r, vertical: 12.r),
                              itemBuilder: (context, index) {
                                final trip = listTripDeposit[index];
                                final tripType = TripType.fromValue(trip.type);
                                return Row(
                                  children: [
                                    Container(
                                      width: AppSizes.square.r32,
                                      height: AppSizes.square.r32,
                                      decoration: BoxDecoration(
                                        color: AppColor.neutral100,
                                        borderRadius:
                                            BorderRadius.circular(1000),
                                      ),
                                      child: CustomIcon(
                                          path: AppSvgs.tablerCarFilledSvg),
                                    ),
                                    SizedBox(width: AppSizes.width.w12),
                                    Expanded(
                                        child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          '${trip.pickupLocationId?.address} ${tripType == TripType.AIRPORT ? '→ ${trip.dropoffLocationId?.address}' : ''} ',
                                          style:
                                              AppStyle.body15RegularTextPrimary,
                                        ),
                                        SizedBox(height: AppSizes.height.h4),
                                        CustomText(
                                          'Giờ hẹn: ${DatetimeUtils.formatDateTime(trip.dateStart)}',
                                          style:
                                              AppStyle.body12RegularSecondary,
                                        )
                                      ],
                                    )),
                                    SizedBox(width: AppSizes.width.w12),
                                    InkWell(
                                      onTap: () {
                                        AppBottomSheet.show(context,
                                            enableDrag: false,
                                            child: TripDepositPopup(
                                                onRejectTrip: () =>
                                                    context.router.pop(),
                                                socketDepositTripModel: trip,
                                                onAcceptTrip: () {
                                                  if (trip.id != null) {
                                                    _bloc.add(
                                                        AvailableDepositTripEvent
                                                            .acceptTrip(trip));
                                                    context.router.pop();
                                                  }
                                                }));
                                      },
                                      child: CustomIcon(
                                        path: AppSvgs.showIcSvg,
                                        color: AppColor.neutral400,
                                      ),
                                    )
                                  ],
                                );
                              },
                              separatorBuilder: (context, index) =>
                                  CustomDivider(
                                    height: 32.0,
                                  ),
                              itemCount: listTripDeposit.length));
                    },
                  )
                ],
              ),
            );
          },
        ));
  }
}
