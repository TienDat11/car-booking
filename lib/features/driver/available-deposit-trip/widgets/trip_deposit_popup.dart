// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/widgets.dart';
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/utils/price_ultis.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/custom_single_location.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/data/model/trip/socket_deposit_trip_model.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/trip_type.dart';

class TripDepositPopup extends StatelessWidget {
  final void Function()? onRejectTrip;
  final void Function()? onAcceptTrip;
  final SocketDepositTripModel? socketDepositTripModel;

  const TripDepositPopup({
    super.key,
    this.onRejectTrip,
    this.onAcceptTrip,
    this.socketDepositTripModel,
  });

  bool get isAirport =>
      TripType.fromValue(socketDepositTripModel?.type) == TripType.AIRPORT;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildTitle(),
        SizedBox(height: AppSizes.height.h16),
        _buildLocation(),
        CustomDivider(height: AppSizes.height.h32),
        _buildTripInfo(),
        CustomDivider(height: AppSizes.height.h32),
        _buildPriceInfo(),
        SizedBox(height: AppSizes.height.h16),
        _buildActionButtons(),
      ],
    );
  }

  Widget _buildTitle() {
    return CustomText(
      isAirport ? 'CUỐC XE SÂN BAY' : 'CUỐC XE THEO TOUR',
      style: AppStyle.heading20BoldTextPrimary,
    );
  }

  Widget _buildLocation() {
    if (isAirport) {
      return PickupDropoffWidget(
        pickupName: socketDepositTripModel?.pickupLocationId?.name ?? '',
        pickupAddress: socketDepositTripModel?.pickupLocationId?.address ?? '',
        dropoffName: socketDepositTripModel?.dropoffLocationId?.name ?? '',
        dropoffAddress:
            socketDepositTripModel?.dropoffLocationId?.address ?? '',
      );
    }
    return CustomSingleLocation(
      title: 'Điểm đón',
      address: socketDepositTripModel?.pickupLocationId?.address ?? '',
    );
  }

  Widget _buildTripInfo() {
    final widgets = <Widget>[
      _rowSpace(
        'Loại xe',
        VehicleType.fromValue(socketDepositTripModel?.vehicleType).title,
      ),
      SizedBox(height: AppSizes.height.h16),
    ];

    if (!isAirport) {
      widgets.addAll([
        _rowSpace('Số ngày thuê', '${socketDepositTripModel?.duration} ngày'),
        SizedBox(height: AppSizes.height.h16),
        _rowSpace(
          'Thời gian thuê',
          '${DatetimeUtils.formatDate(socketDepositTripModel?.dateStart)}'
              ' - ${DatetimeUtils.formatDate(socketDepositTripModel?.dateEnd)}',
        ),
        SizedBox(height: AppSizes.height.h16),
      ]);
    }

    widgets.add(
      _rowSpace(
        'Thời gian đón khách',
        DatetimeUtils.formatDateTime(socketDepositTripModel?.timePickUp),
        isHighlight: true,
      ),
    );

    return Column(children: widgets);
  }

  Widget _buildPriceInfo() {
    return Column(
      children: [
        _rowSpace(
          'Giá thu khách',
          formatCurrency(socketDepositTripModel?.customerPrice ?? 0),
          isPrice: true,
        ),
        SizedBox(height: AppSizes.height.h16),
        _rowSpace(
          'Phí hoa hồng',
          formatCurrency(socketDepositTripModel?.rosePrice?.toInt() ?? 0),
          isPrice: true,
        ),
        SizedBox(height: AppSizes.height.h16),
        _rowSpace(
          'Điểm khấu trừ',
          '-${socketDepositTripModel?.point?.toStringAsFixed(0)} điểm',
          isPrice: true,
        ),
      ],
    );
  }

  Widget _rowSpace(String left, String right,
      {bool isHighlight = false, bool isPrice = false}) {
    return TextRowSpaceWidget(
      leftText: left,
      leftTextStyle: AppStyle.heading15SemiBoldSecondary,
      rightText: right,
      rightTextStyle: isHighlight
          ? AppStyle.heading16SemiBoldTextPrimary
              .copyWith(color: AppColor.accentAlert)
          : isPrice
              ? AppStyle.heading18SemiBoldTextPrimary
              : AppStyle.body15RegularTextPrimary,
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Flexible(
          child: CustomOutlinedButton(
            text: 'Từ chối',
            onPressed: onRejectTrip,
          ),
        ),
        SizedBox(width: AppSizes.width.w16),
        Flexible(
          child: CustomButton(
            text: 'Nhận cuốc',
            onPressed: onAcceptTrip,
          ),
        ),
      ],
    );
  }
}
