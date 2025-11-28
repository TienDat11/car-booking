import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/core/widgets/custom-text-field/custom_text_field.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:flutter/material.dart';

class BookingInput extends StatelessWidget {
  const BookingInput({
    super.key,
    required this.controller,
    this.hintText,
    this.validator,
    this.textInputType,
    required this.icon,
    this.enabled = true,
  });

  final TextEditingController controller;
  final String? hintText;
  final String? Function(String?)? validator;
  final TextInputType? textInputType;
  final String icon;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        spacing: AppSizes.width.w8,
        children: [
          CustomIcon(path: icon),
          Expanded(
            child: CustomTextField(
              controller: controller,
              validator: validator,
              hintText: hintText,
              textInputType: textInputType,
              enabled: enabled,
            ),
          ),
        ],
      ),
    );
  }
}
