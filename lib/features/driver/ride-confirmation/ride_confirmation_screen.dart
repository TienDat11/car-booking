// ignore_for_file: public_member_api_docs, sort_constructors_first

// Flutter imports:
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/features/driver/accept-trip/accept_trip_screen.dart';
import 'package:carbooking/features/driver/ride-confirmation/bloc/ride_confirmation_bloc.dart';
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
import 'package:carbooking/core/widgets/common/custom_wallet_widget.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/status/status_widget.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';

part 'ride_confirmation_screen_mixin.dart';

@RoutePage()
class RideConfirmationScreen extends StatefulWidget {
  const RideConfirmationScreen({
    super.key,
    // required this.driverTripStatusType,
  });
  // final DriverTripStatusType driverTripStatusType;

  @override
  State<RideConfirmationScreen> createState() => _RideConfirmationScreenState();
}

class _RideConfirmationScreenState extends State<RideConfirmationScreen>
    with RideConfirmationScreenMixin {
  late RideConfirmationBloc _bloc;
  @override
  void initState() {
    _bloc = di.get<RideConfirmationBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(RideConfirmationEvent.initial());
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
      appBar: CustomSmallAppbar(title: 'Thông tin cuốc xe'),
      bloc: _bloc,
      body: ListView(
        padding: AppPadding.viewPaddingHori16Veti24,
        children: [
          TextRowSpaceWidget(
            leftText: 'Trạng thái thực hiện',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightWidget: StatusWidget(),
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Hình thức chuyến',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightText: 'Đặt xe sân bay',
            rightTextStyle: AppStyle.body15RegularTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Loại xe',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightText: '4 chổ',
            rightTextStyle: AppStyle.body15RegularTextPrimary,
          ),
          CustomDivider(height: AppSizes.height.h32),
          TextRowSpaceWidget(
            leftText: 'Thời gian đón khách',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightText: DatetimeUtils.formatDateTime(DateTime.now()),
            rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Số điện thoại khách đi',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightText: '0900xxxxxx',
            rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          CustomText(
            textAlign: TextAlign.right,
            'Số điện thoại của khách đi sẽ được hiển thị \n2 giờ trước thời gian hẹn.',
            style: AppStyle.body14RegularItalicSecondary,
          ),
          SizedBox(height: AppSizes.height.h16),
          PickupDropoffWidget(
              pickupAddress:
                  'Lô 22-23 B1.17 Khu TĐC Phước Lý, 2, Đinh Liệt, Hoà An, Cẩm Lệ, Đà Nẵng 550000, Vietnam',
              dropoffName: 'Cảng hàng không quốc tế Đà Nẵng',
              dropoffAddress:
                  'Hòa Thuận Tây, Quận Hải Châu, Thành phố Đà Nẵng, Việt Nam'),
          CustomDivider(height: AppSizes.height.h32),
          TextRowSpaceWidget(
            leftText: 'Giá thu khách',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightText: '250,000đ',
            rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Giá giao xe',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightText: '250,000đ',
            rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
          ),
          CustomDivider(height: AppSizes.height.h32),
          TextRowSpaceWidget(
            leftText: 'Điểm khấu trừ',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightText: '-15 điểm',
            rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Hình thức',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightWidget: CustomWalletWidget(),
          ),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Mã đơn hàng',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightText: 'RD090012548',
            rightTextStyle: AppStyle.body15RegularTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          CustomText(
            textAlign: TextAlign.left,
            'Điểm khấu trừ sẽ được chuyển qua Ví điểm của Người đặt cuốc khi bạn xác nhận hoàn thành chuyến đi.',
            style: AppStyle.body14RegularItalicSecondary,
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        child: Column(
          children: [
            CustomButton(
              icon: AppSvgs.callIcSvg,
              text: 'Liên hệ Khách đi',
              backgroundColor: AppColor.neutral900,
              onPressed: contactCustomer,
            ),
            SizedBox(height: AppSizes.height.h16),
            Row(
              children: [
                Expanded(
                    flex: 108,
                    child: CustomOutlinedButton(
                      text: 'Huỷ cuốc',
                      foregroundColor: AppColor.accentAlert,
                      onPressed: cancelTrip,
                    )),
                SizedBox(width: AppSizes.width.w16),
                Expanded(
                  flex: 234,
                  child: CustomButton(
                    icon: AppSvgs.chatSvg,
                    text: 'Nhắn cho người đặt',
                    backgroundColor: AppColor.neutral900,
                    onPressed: sendMessageToBooker,
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  @override
  void cancelTrip() {
    _bloc.add(RideConfirmationEvent.cancelTripPressed());
  }

  @override
  void contactCustomer() {
    _bloc.add(RideConfirmationEvent.contactCustomerPressed());
  }

  @override
  void sendMessageToBooker() {
    _bloc.add(RideConfirmationEvent.sendMessageToBookerPressed());
  }
}
