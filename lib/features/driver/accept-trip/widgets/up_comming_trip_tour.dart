import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/dialog/app_dialog.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:flutter/widgets.dart';

class UpCommingTrip {
  static Future<void> show(
    BuildContext context, {
    required String title,
    String? pickupTime,
    String? rentalTime,
    String? pickupName,
    String? pickupAddress,
    String? drooffName,
    String? drooffAddress,
    void Function()? onTransferTrip,
    void Function()? onConfirmTrip,
  }) {
    return AppDialog.show(context,
        iconPath: AppSvgs.mdiCarConnectedIcSvg,
        barrierDismissible: false,
        title: title,
        contentWidget: Column(
          children: [
            TextRowSpaceWidget(
              leftText: 'Thời gian đón khách',
              leftTextStyle: AppStyle.heading15SemiBoldSecondary,
              rightText: pickupTime,
              rightTextStyle: AppStyle.heading16SemiBoldTextPrimary,
            ),
            if (rentalTime != null) ...[
              SizedBox(height: AppSizes.height.h16),
              TextRowSpaceWidget(
                leftText: 'Thời gian thuê',
                leftTextStyle: AppStyle.heading15SemiBoldSecondary,
                rightText: rentalTime,
                rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
              ),
            ],
            CustomDivider(height: AppSizes.height.h16),
            PickupDropoffWidget(
                pickupName: pickupName,
                dropoffName: drooffName,
                pickupAddress: pickupAddress,
                dropoffAddress: drooffAddress),
          ],
        ),
        actions: [
          Row(
            children: [
              Expanded(
                  child: CustomOutlinedButton(
                      text: 'Chuyển cuốc', onPressed: onTransferTrip)),
              SizedBox(width: AppSizes.width.w16),
              Expanded(
                  child:
                      CustomButton(text: 'Xác nhận', onPressed: onConfirmTrip))
            ],
          )
        ]);
  }
}
