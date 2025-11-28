import 'package:auto_route/auto_route.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/features/driver/upcoming-ride-detail/bloc/upcoming_ride_detail_bloc.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/appbar/custom_appbar.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
part 'upcoming_ride_detail_screen_mixin.dart';

@RoutePage()
class UpcomingRideDetailScreen extends StatefulWidget {
  const UpcomingRideDetailScreen({super.key});

  @override
  State<UpcomingRideDetailScreen> createState() =>
      _UpcomingRideDetailScreenState();
}

class _UpcomingRideDetailScreenState extends State<UpcomingRideDetailScreen>
    with UpcomingRideDetailScreenMixin {
  late UpcomingRideDetailBloc _bloc;

  @override
  void initState() {
    _bloc = di.get<UpcomingRideDetailBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(UpcomingRideDetailEvent.initial('1'));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView(
      appBar: CustomSmallAppbar(title: 'Thông tin cuốc xe'),
      body: ListView(
        padding: AppPadding.viewPaddingHori16Veti24,
        children: [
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
            rightText: 'Xe 4 chổ',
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
            rightText: '0739645353',
            rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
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
            rightText: '200,000đ',
            rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
          ),
          SizedBox(height: AppSizes.height.h16),
          SizedBox(height: AppSizes.height.h16),
          TextRowSpaceWidget(
            leftText: 'Điểm khấu trừ',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightText: '-15 điểm',
            rightTextStyle: AppStyle.heading18SemiBoldTextPrimary,
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        child: Column(
          children: [
            CustomButton(
              text: 'Liên hệ khách đi',
              backgroundColor: AppColor.neutral900,
              icon: AppSvgs.callIcSvg,
              onPressed: onContactCustomer,
            ),
            SizedBox(height: AppSizes.width.w16),
            Row(
              children: [
                Expanded(
                  flex: 114,
                  child: CustomOutlinedButton(
                    text: 'Huỷ cuốc',
                    foregroundColor: AppColor.accentAlert,
                    onPressed: onCancelTrip,
                  ),
                ),
                SizedBox(width: AppSizes.width.w16),
                Expanded(
                  flex: 228,
                  child: CustomButton(
                    text: 'Đã đến',
                    onPressed: onArrived,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  @override
  void onArrived() {
    _bloc.add(UpcomingRideDetailEvent.arrived());
  }

  @override
  void onCancelTrip() {
    _bloc.add(UpcomingRideDetailEvent.cancelTrip());
  }

  @override
  void onContactCustomer() {
    _bloc.add(UpcomingRideDetailEvent.contactCustomer());
  }
}
