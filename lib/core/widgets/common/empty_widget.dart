// Flutter imports:
import 'package:flutter/widgets.dart';

// Project imports:
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class EmptyWidget extends StatelessWidget {
  const EmptyWidget({super.key, this.message});
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomIcon(
          path: AppSvgs.emptySvg,
          size: AppSizes.square.r160,
        ),
        if (message != null) ...[
          SizedBox(height: AppSizes.height.h24),
          CustomText(message!, style: AppStyle.body15RegularTextPrimary)
        ]
      ],
    );
  }
}
