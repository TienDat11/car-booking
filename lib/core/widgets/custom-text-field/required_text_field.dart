import 'package:flutter/material.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/widgets/custom-text-field/custom_text_field.dart';
import 'package:carbooking/core/widgets/text/required_label_widget.dart';

class RequiredTextField extends StatelessWidget {
  const RequiredTextField({
    super.key,
    required this.labelText,
    required this.hintText,
    this.isRequired = true,
    this.isHorizontal = false,
    this.spacing,
    this.labelTextWidth,
    this.textInputType,
    this.controller,
    this.isPassword = false,
    this.textInputAction,
    this.errorMessage,
    this.guidanceMessage,
    this.validator,
    this.onChanged,
    this.enabled,
    this.autovalidateMode,
  });

  final String labelText;
  final String hintText;
  final bool isRequired;
  final bool isHorizontal;
  final double? spacing;
  final double? labelTextWidth;
  final TextInputType? textInputType;
  final TextEditingController? controller;
  final bool isPassword;
  final TextInputAction? textInputAction;
  final String? errorMessage;
  final String? guidanceMessage;
  final FormFieldValidator<String>? validator;
  final void Function(String)? onChanged;
  final bool? enabled;
  final AutovalidateMode? autovalidateMode;

  @override
  Widget build(BuildContext context) {
    final label = RequiredLabelWidget(
      labelText: labelText,
      isRequired: isRequired,
    );

    final textField = CustomTextField(
      isPassword: isPassword,
      hintText: hintText,
      textInputType: textInputType,
      controller: controller,
      textInputAction: textInputAction,
      errorMessage: errorMessage,
      guidanceMessage: guidanceMessage,
      validator: validator,
      onChanged: onChanged,
      autovalidateMode: autovalidateMode,
      enabled: enabled ?? true,
    );

    return isHorizontal
        ? IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(width: labelTextWidth, child: label),
                SizedBox(width: spacing ?? AppSizes.width.w8),
                Expanded(child: textField),
              ],
            ),
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              label,
              SizedBox(height: spacing ?? AppSizes.height.h8),
              textField
            ],
          );
  }
}
