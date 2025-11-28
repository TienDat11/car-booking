// Flutter imports:
import 'package:carbooking/core/widgets/common/pickup_dropoff_indicator.dart';
import 'package:flutter/widgets.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/constants/constants.dart';

class PickupDropoffWidget extends StatelessWidget {
  const PickupDropoffWidget({
    super.key,
    required this.pickupAddress,
    required this.dropoffAddress,
    this.pickupName,
    this.dropoffName,
  });

  final String? pickupAddress;
  final String? pickupName;
  final String? dropoffAddress;
  final String? dropoffName;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PickupDropoffIndicator(),
          SizedBox(width: AppSizes.width.w12),
          _buildRightColumn(),
        ],
      ),
    );
  }

  Widget _buildRightColumn() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabelAndText('Điểm đón', pickupAddress ?? Constants.kEmpty,
              name: pickupName),
          SizedBox(height: AppSizes.height.h16),
          _buildLabelAndText('Điểm đến', dropoffAddress ?? Constants.kEmpty,
              name: dropoffName),
        ],
      ),
    );
  }

  Widget _buildLabelAndText(String label, String value, {String? name}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(label, style: AppStyle.heading15SemiBoldSecondary),
        if (name != null) ...[
          SizedBox(height: AppSizes.height.h4),
          CustomText(name, style: AppStyle.heading16SemiBoldTextPrimary)
        ],
        SizedBox(height: AppSizes.height.h4),
        CustomText(
          value,
          style: AppStyle.body15RegularTextPrimary,
        ),
      ],
    );
  }
}
