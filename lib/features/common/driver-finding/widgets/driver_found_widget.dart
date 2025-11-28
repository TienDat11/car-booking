import 'package:auto_route/auto_route.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/core/widgets/appbar/custom_small_appbar.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/custom_user_info.dart';
import 'package:carbooking/core/widgets/common/custom_wallet_widget.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/status/status_widget.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/features/common/driver-finding/bloc/driver_finding_bloc.dart';
import 'package:flutter/widgets.dart';

class DriverFoundWidget extends StatelessWidget {
  final DriverFindingState state;
  final DriverFindingBloc bloc;
  const DriverFoundWidget({super.key, required this.state, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomSmallAppbar(
          onBack: () {},
          title: state.tripStatus == TripStatus.coming
              ? 'Tài xế đã đến lúc'
              : 'Tài xế đang đến điểm đón!',
          rightTitle: state.tripStatus == TripStatus.coming
              ? Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.width.w8,
                    vertical: AppSizes.height.h2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.neutral200,
                    borderRadius: BorderRadius.circular(AppSizes.square.r99),
                  ),
                  child: CustomText(
                    DatetimeUtils.formatHourWithAmPm(DateTime.now()),
                    style: AppStyle.heading16SemiBoldTextPrimary,
                  ),
                )
              : null,
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: AppSizes.width.w16)
                .copyWith(bottom: AppSizes.height.h24),
            children: [
              SizedBox(height: AppSizes.height.h24),
              if (state.tripStatus != TripStatus.waiting) ...[
                DriverInfo(
                  name: state.currentTrip?.userDriverData?.fullName ?? '',
                  role: UserType.DRIVER.title,
                  plateNumber:
                      state.currentTrip?.userDriverData?.licensePlate ?? '',
                  carInfo:
                      state.currentTrip?.userDriverData?.vehicleBrand ?? '',
                ),
                CustomDivider(height: AppSizes.height.h32),
              ],
              TextRowSpaceWidget(
                leftText: 'Số điện thoại khách đi',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: state.currentTrip?.phoneCustomer ?? '',
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              PickupDropoffWidget(
                pickupAddress: state.currentTrip?.pickupLocation.address,
                dropoffAddress: state.currentTrip?.dropoffLocation.address,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Mã đơn hàng',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: state.currentTrip?.code ?? '',
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Trạng thái thực hiện',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightWidget:
                    StatusWidget(statusType: state.currentTrip?.status),
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Điểm thưởng',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: '+${state.currentTrip?.point ?? 0} điểm',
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
              TextRowSpaceWidget(
                leftText: 'Số điện thoại khách đi',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: state.currentTrip?.phoneCustomer ?? '',
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              PickupDropoffWidget(
                pickupAddress: state.currentTrip?.pickupLocation.address,
                dropoffAddress: state.currentTrip?.dropoffLocation.address,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Mã đơn hàng',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: state.currentTrip?.code ?? '',
                rightTextStyle: AppStyle.body15RegularTextPrimary,
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Trạng thái thực hiện',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightWidget:
                    StatusWidget(statusType: state.currentTrip?.status),
              ),
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Điểm thưởng',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: '+${state.currentTrip?.point ?? 0} điểm',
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
          ),
        ),
        CustomBottomBar(
          child: Row(
            children: [
              Expanded(
                flex: 4,
                child: CustomOutlinedButton(
                    text: 'Huỷ chuyến',
                    foregroundColor: AppColor.accentAlert,
                    onPressed: () {
                      bloc.add(DriverFindingEvent.cancelTrip());
                    }),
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
                    final room = state.newRoom;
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
        )
      ],
    );
  }
}
