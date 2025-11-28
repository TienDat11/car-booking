import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';
import 'package:flutter/material.dart';

class RoseFeeWidget extends StatelessWidget {
  final double value;
  const RoseFeeWidget({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return TextRowSpaceWidget(
      leftWidget: RichText(
        text: TextSpan(
          text: 'Hoa Hồng',
          style: AppStyle.body15RegularTextPrimary,
          children: [
            const TextSpan(
              text: ' *',
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),
      ),
      rightText: '${value.toStringAsFixed(0)} điểm',
      rightTextStyle: AppStyle.heading18SemiBoldPrimary,
    );
  }
}
