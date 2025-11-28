// Flutter imports:
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/domain/entities/geo/address_entity.dart';

import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/enums/booking_status.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/payment_method.dart';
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
import 'package:carbooking/features/common/driver-found/bloc/driver_found_bloc.dart';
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
import 'package:carbooking/core/widgets/common/custom_user_info.dart';
import 'package:carbooking/core/widgets/common/custom_wallet_widget.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/status/status_widget.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';

@RoutePage()
class DriverFoundScreen extends StatefulWidget {
  final SocketCurrentTripEntity currentTrip;
  const DriverFoundScreen({
    super.key,
    required this.currentTrip,
  });

  @override
  State<DriverFoundScreen> createState() => _DriverFoundScreenState();
}

class _DriverFoundScreenState extends State<DriverFoundScreen> {
  late final DriverFoundBloc _bloc;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _bloc = di.get<DriverFoundBloc>();
    // Dispatch initial sau frame đầu để tránh build lần 1 thiếu state
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(DriverFoundEvent.initial(widget.currentTrip));
    });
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
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: BlocSelector<DriverFoundBloc, DriverFoundState, DateTime?>(
          selector: (state) => state.comingTime,
          builder: (context, comingTime) {
            final hasTime = comingTime != null;
            return CustomSmallAppbar(
              title:
                  hasTime ? 'Tài xế đã đến lúc' : 'Tài xế đang đến điểm đón!',
              rightTitle: hasTime
                  ? Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.width.w8,
                        vertical: AppSizes.height.h2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.neutral200,
                        borderRadius:
                            BorderRadius.circular(AppSizes.square.r99),
                      ),
                      child: CustomText(
                        DatetimeUtils.formatHourWithAmPm(comingTime),
                        style: AppStyle.heading16SemiBoldTextPrimary,
                      ),
                    )
                  : null,
            );
          },
        ),
      ),
      body: BlocSelector<DriverFoundBloc, DriverFoundState,
          SocketCurrentTripEntity?>(
        selector: (state) => state.currentTripData,
        builder: (context, currentTrip) {
          if (currentTrip == null) {
            // Lần build đầu khi state chưa có dữ liệu
            return const Center(child: CircularProgressIndicator());
          }

          final driver = currentTrip.userDriverData;
          return ListView(
            padding: AppPadding.viewPaddingHori16Veti24,
            children: [
              if (currentTrip.status == TripStatus.waiting)
                SizedBox.shrink()
              else ...[
                DriverInfo(
                  name: driver?.fullName ?? '',
                  role: UserType.DRIVER.title,
                  plateNumber: driver?.licensePlate ?? '',
                  carInfo: driver?.vehicleBrand ?? '',
                ),
                CustomDivider(height: AppSizes.height.h32),
              ],
              TextRowSpaceWidget(
                leftText: 'Số điện thoại khách đi',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: currentTrip.phoneCustomer ?? '',
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              PickupDropoffWidget(
                pickupAddress: currentTrip.pickupLocation.address,
                dropoffAddress: currentTrip.dropoffLocation.address,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Mã đơn hàng',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: currentTrip.code ?? '',
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Trạng thái thực hiện',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightWidget: StatusWidget(statusType: currentTrip.status),
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Điểm thưởng',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: '+${currentTrip.point ?? 0} điểm',
                rightTextStyle: AppStyle.heading18SemiBoldPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Hình thức',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightWidget: const CustomWalletWidget(),
              ),
              SizedBox(height: AppSizes.height.h16),
              CustomText(
                'Điểm thưởng sẽ được cộng vào Ví điểm khi chuyến đi được xác nhận hoàn thành.',
                style: AppStyle.body14RegularItalicSecondary,
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: BlocListener<DriverFoundBloc, DriverFoundState>(
        listener: (context, state) {
          if (!_navigated &&
              state.currentTripData?.status == TripStatus.completed) {
            _navigated = true;
            if (!mounted) return;
            context.router.replace(
              ActivityTripDetailRoute(tripId: state.currentTripData?.id ?? ''),
            );
          }
        },
        child: BlocBuilder<DriverFoundBloc, DriverFoundState>(
          builder: (context, state) {
            final currentTrip = state.currentTripData;
            final room = state.newRoom;
            final currentUserId = state.currentTripData?.userPartnerData.userId;
            final driverName = currentTrip?.userDriverData?.fullName;

            return CustomBottomBar(
              child: Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: CustomOutlinedButton(
                      text: 'Huỷ chuyến',
                      foregroundColor: AppColor.accentAlert,
                      onPressed: () => _bloc.add(
                        const DriverFoundEvent.cancelTrip(),
                      ),
                    ),
                  ),
                  SizedBox(width: AppSizes.width.w16),
                  Expanded(
                    flex: 6,
                    child: CustomButton(
                      icon: AppSvgs.chatSvg,
                      text: 'Nhắn cho tài xế',
                      foregroundColor: AppColor.white,
                      backgroundColor: AppColor.neutral900,
                      onPressed: () {
                        if (room?.id == null ||
                            room!.id.isEmpty) {
                          return;
                        }

                        context.router.push(ChatDetailRoute(
                          roomId: room.id,
                        ));
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
