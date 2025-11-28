// Flutter imports:
import 'package:flutter/widgets.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';

class PickupDropoffIndicator extends StatelessWidget {
  const PickupDropoffIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSizes.height.h12),
      child: Column(
        children: [
          CustomIcon(
            path: AppSvgs.pickupLocationIcSvg,
            size: AppSizes.square.r12,
          ),
          SizedBox(height: AppSizes.height.h4),
          _dot(),
          SizedBox(height: AppSizes.height.h4),
          _line(),
          SizedBox(height: AppSizes.height.h4),
          CustomIcon(
            path: AppSvgs.locationIcSvg,
            size: AppSizes.square.r20,
          ),
        ],
      ),
    );
  }

  Widget _dot() {
    return Container(
      width: AppSizes.square.r3,
      height: AppSizes.square.r3,
      decoration: BoxDecoration(
        color: AppColor.neutral200,
        borderRadius: BorderRadius.circular(AppSizes.square.r99),
      ),
    );
  }

  Widget _line() {
    return Expanded(
      child: Container(
        width: AppSizes.square.r3,
        decoration: BoxDecoration(
          color: AppColor.neutral200,
          borderRadius: BorderRadius.circular(AppSizes.square.r99),
        ),
      ),
    );
  }
}
