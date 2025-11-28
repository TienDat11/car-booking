// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/widgets/dropdown/custom_dropdown.dart';
import 'package:carbooking/core/widgets/text/required_label_widget.dart';

class RequiredDropdown extends StatelessWidget {
  const RequiredDropdown({
    super.key,
    required this.labelText,
    required this.items,
    this.isRequired = true,
    this.isHorizontal = false,
    this.spacing,
    this.value,
    this.onChanged,
    this.hintText,
    this.validator,
    this.selectedTextStyle,
    this.unselectedTextStyle,
  });

  final String labelText;
  final List<String> items;
  final bool isRequired;
  final bool isHorizontal;
  final double? spacing;
  final String? value;
  final Function(String?)? onChanged;
  final String? hintText;
  final String? Function(String?)? validator;
  final TextStyle? selectedTextStyle;

  final TextStyle? unselectedTextStyle;

  @override
  Widget build(BuildContext context) {
    final label = RequiredLabelWidget(
      labelText: labelText,
      isRequired: isRequired,
    );
    final dropdown = CustomDropdown(
      items: items,
      onChanged: onChanged,
      value: value,
      hintText: hintText,
      validator: validator,
      selectedTextStyle: selectedTextStyle,
      unselectedTextStyle: unselectedTextStyle,
    );
    return isHorizontal
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              label,
              SizedBox(width: spacing ?? AppSizes.width.w8),
              Expanded(child: dropdown)
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              label,
              SizedBox(height: spacing ?? AppSizes.height.h8),
              dropdown
            ],
          );
  }
}
