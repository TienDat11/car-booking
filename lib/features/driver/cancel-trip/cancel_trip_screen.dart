// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/features/common/ride-cancelation/bloc/ride_cancelation_bloc.dart';
import 'package:carbooking/features/driver/cancel-trip/bloc/cancel_trip_bloc.dart';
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

part 'cancel_trip_screen_mixin.dart';

@RoutePage()
class CancelTripScreen extends StatefulWidget {
  const CancelTripScreen({super.key});

  @override
  State<CancelTripScreen> createState() => _CancelTripScreenState();
}

class _CancelTripScreenState extends State<CancelTripScreen>
    with CancelTripScreenMixin {
  late CancelTripBloc _bloc;

  @override
  void initState() {
    _bloc = di.get<CancelTripBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(CancelTripEvent.initial());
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
      body: ListView(
        padding: AppPadding.viewPaddingHori16Veti24,
        children: [
          PickupDropoffWidget(
              pickupAddress:
                  'Lô 22-23 B1.17 Khu TĐC Phước Lý, 2, Đinh Liệt, Hoà An, Cẩm Lệ, Đà Nẵng 550000, Vietnam',
              dropoffName: 'Cảng hàng không quốc tế Đà Nẵng',
              dropoffAddress:
                  'Hòa Thuận Tây, Quận Hải Châu, Thành phố Đà Nẵng, Việt Nam'),
          CustomDivider(height: AppSizes.height.h32),
          TextRowSpaceWidget(
            leftText: 'Trạng thái thực hiện',
            leftTextStyle: AppStyle.heading15SemiBoldSecondary,
            rightWidget: StatusWidget(),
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
            'Lý do huỷ cuốc',
            style: AppStyle.heading15SemiBoldSecondary,
          ),
          SizedBox(height: AppSizes.height.h16),
          ...DriverCancelReason.values.map((e) => InkWell(
                onTap: () => _bloc.add(CancelTripEvent.selectCancelReason(e)),
                child: BlocSelector<CancelTripBloc, CancelTripState,
                    DriverCancelReason>(
                  selector: (state) {
                    return state.cancelReason;
                  },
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
                            e.description,
                            style: AppStyle.heading15SemiBoldTextPrimary,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ))
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        child: Column(
          children: [
            CustomButton(
                text: 'Xác nhận huỷ cuốc', onPressed: onConfirmCancelTrip),
            SizedBox(height: AppSizes.height.h16),
            CustomOutlinedButton(
              text: 'Giữ cuốc',
              onPressed: onKeepTrip,
            )
          ],
        ),
      ),
    );
  }

  @override
  void onConfirmCancelTrip() {
    _bloc.add(CancelTripEvent.onConfirmCancelTrip());
  }

  @override
  void onKeepTrip() {}
}
