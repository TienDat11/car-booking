// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';

class CustomWalletWidget extends StatelessWidget {
  const CustomWalletWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomIcon(
          path: AppSvgs.walletPrimarySvg,
          size: AppSizes.square.r24,
        ),
        SizedBox(width: AppSizes.width.w8),
        Text('Ví điểm', style: AppStyle.body15RegularTextPrimary)
      ],
    );
  }
}
