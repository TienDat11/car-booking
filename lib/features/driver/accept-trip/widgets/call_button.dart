import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/utils/dialer_utils.dart'; // ← IMPORT MỚI
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:flutter/material.dart';

class CallButton extends StatelessWidget {
  final String phoneNumber;

  const CallButton({super.key, required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => DialerUtils.openDialer(
        context: context,
        phoneNumber: phoneNumber,
      ),
      child: CustomIcon(
        path: AppSvgs.cricleCallSvg,
        size: AppSizes.square.r48,
      ),
    );
  }
}
