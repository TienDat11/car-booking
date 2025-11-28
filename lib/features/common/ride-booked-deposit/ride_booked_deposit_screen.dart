// Flutter imports:
import 'package:carbooking/core/utils/price_ultis.dart';
import 'package:carbooking/core/widgets/common/custom_single_location.dart';
import 'package:carbooking/data/model/trip/trip_detail_model.dart';
import 'package:carbooking/domain/entities/booking/tour_booking_entity.dart';
import 'package:carbooking/domain/entities/geo/address_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';

import 'package:carbooking/domain/enums/booking_status.dart';
import 'package:carbooking/domain/enums/booking_type.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/payment_method.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/features/common/ride-booked-deposit/bloc/ride_booked_deposit_bloc.dart';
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
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/status/status_widget.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/core/utils/notification_utils.dart';

@RoutePage()
class RideBookedDepositScreen extends StatefulWidget {
  final String tripId;

  const RideBookedDepositScreen({super.key, required this.tripId});

  @override
  State<RideBookedDepositScreen> createState() =>
      _RideBookedDepositScreenState();
}

class _RideBookedDepositScreenState extends State<RideBookedDepositScreen> {
  late RideBookedDepositBloc _bloc;

  @override
  void initState() {
    _bloc = di.get();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(RideBookedDepositEvent.initial(widget.tripId));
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
      appBar: CustomSmallAppbar(title: 'Thông tin chuyến đi'),
      body: BlocSelector<RideBookedDepositBloc, RideBookedDepositState, bool>(
        selector: (state) => state.hasDriver,
        builder: (context, hasDriver) {
          return ListView(
            padding: AppPadding.viewPaddingHori16Veti24,
            children: [
              if (hasDriver) ...[
                DriverInfo(
                  name: 'Nguyễn Minh',
                  role: 'Tài xế',
                  plateNumber: '43A-12345',
                  carInfo: 'Honda Civic - Trắng',
                ),
                CustomDivider(height: AppSizes.height.h32),
              ],
              _buildTripInfo(hasDriver),
              SizedBox(height: AppSizes.height.h16),
              _buildRewardNote(),
            ],
          );
        },
      ),
      bottomNavigationBar:
          BlocSelector<RideBookedDepositBloc, RideBookedDepositState, bool>(
        selector: (state) => state.hasDriver,
        builder: (context, hasDriver) {
          return _buildBottomBar(hasDriver);
        },
      ),
    );
  }

  Widget _buildTripInfo(bool hasDriver) {
    return BlocSelector<RideBookedDepositBloc, RideBookedDepositState,
            TripDetailEntity?>(
        selector: (state) => state.tripDetailModel,
        builder: (context, booking) {
          final tripType = TripType.fromValue(booking?.type);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _infoRow('Hình thức chuyến', tripType.title),
              _infoRow(
                  'Loại xe', VehicleType.fromValue(booking?.vehicleType).title),
              if (tripType == TripType.TOUR) ...[
                _infoRow('Số ngày thuê', '${booking?.duration ?? 0} ngày'),
                _infoRow(
                  'Thời gian thuê',
                  '${DatetimeUtils.formatDate(
                    booking?.dateStart ?? DateTime.now(),
                  )} - ${DatetimeUtils.formatDate(
                    booking?.dateEnd ?? DateTime.now(),
                  )}',
                ),
              ],
              _infoRow(
                  'Thời gian đón khách',
                  DatetimeUtils.formatDateTime(
                    booking?.timePickUp,
                  )),
              _infoRow('Số điện thoại khách đi', booking?.phoneCustomer ?? ''),
              if (tripType == TripType.TOUR)
                CustomSingleLocation(
                  title: 'Điểm đón',
                  address: booking?.pickupLocation.address ?? '',
                ),
              if (tripType == TripType.AIRPORT)
                PickupDropoffWidget(
                  pickupAddress: booking?.pickupLocation.address,
                  dropoffName: booking?.dropoffLocation.name,
                  dropoffAddress: booking?.dropoffLocation.address,
                ),
              CustomDivider(height: AppSizes.height.h32),
              _infoRow('Giá thu khách',
                  formatCurrency((booking?.customerPrice ?? 0.0).toInt()),
                  bold: true),
              _infoRow('Giá giao xe',
                  formatCurrency((booking?.rosePrice ?? 0.0).toInt()),
                  bold: true),
              CustomDivider(height: 0),
              SizedBox(height: AppSizes.height.h16),
              _infoRow('Điểm thưởng', '+${booking?.point?.toInt() ?? 0} điểm',
                  reward: true),
              _infoRowWithWidget('Hình thức', CustomWalletWidget()),
              _infoRow('Mã đơn hàng', booking?.code ?? ''),
              _infoRowWithWidget(
                  'Trạng thái thực hiện',
                  StatusWidget(
                    statusType: TripStatus.fromValue(booking?.status),
                  )),
            ],
          );
        });
  }

  Widget _infoRow(String left, String right,
      {bool bold = false, bool reward = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSizes.height.h16),
      child: TextRowSpaceWidget(
        leftText: left,
        leftTextStyle: AppStyle.heading15SemiBoldSecondary,
        rightText: right,
        rightTextStyle: reward
            ? AppStyle.heading18SemiBoldPrimary
            : bold
                ? AppStyle.heading15SemiBoldTextPrimary
                : AppStyle.body15RegularTextPrimary,
      ),
    );
  }

  Widget _infoRowWithWidget(String left, Widget rightWidget) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSizes.height.h16),
      child: TextRowSpaceWidget(
        leftText: left,
        leftTextStyle: AppStyle.heading15SemiBoldSecondary,
        rightWidget: rightWidget,
      ),
    );
  }

  Widget _buildRewardNote() {
    return CustomText(
      'Điểm thưởng sẽ được cộng vào Ví điểm khi chuyến đi được xác nhận hoàn thành.',
      style: AppStyle.body14RegularItalicSecondary,
    );
  }

  Widget _buildBottomBar(bool hasDriver) {
    return CustomBottomBar(
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: CustomOutlinedButton(
              text: 'Huỷ chuyến',
              foregroundColor: AppColor.accentAlert,
              onPressed: () {
                _bloc.add(RideBookedDepositEvent.cancelTrip());
              },
            ),
          ),
          SizedBox(width: AppSizes.width.w16),
          hasDriver
              ? Expanded(
                  flex: 6,
                  child: CustomButton(
                    icon: AppSvgs.chatSvg,
                    text: 'Nhắn cho tài xế',
                    foregroundColor: AppColor.white,
                    backgroundColor: AppColor.neutral900,
                    onPressed: () {},
                  ),
                )
              : Expanded(
                  flex: 5,
                  child: CustomOutlinedButton(
                    icon: AppSvgs.callIcSvg,
                    text: 'Liên hệ Admin',
                    foregroundColor: AppColor.textPrimary,
                    onPressed: () {},
                  ),
                ),
        ],
      ),
    );
  }
}
