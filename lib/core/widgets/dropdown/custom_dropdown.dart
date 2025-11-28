// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_svg/flutter_svg.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/error/input_error.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class CustomDropdown<T> extends StatefulWidget {
  const CustomDropdown({
    super.key,
    this.onChanged,
    required this.items,
    this.validator,
    this.value,
    this.hintText,
    this.itemLabelBuilder,
    this.selectedTextStyle,
    this.unselectedTextStyle,
  });

  final Function(T?)? onChanged;
  final List<T> items;
  final FormFieldValidator<T>? validator;
  final T? value;
  final String? hintText;

  /// Dùng để tuỳ biến hiển thị label (ví dụ: item.title với enum)
  final String Function(T item)? itemLabelBuilder;

  /// Style cho item được chọn
  final TextStyle? selectedTextStyle;

  /// Style cho item chưa chọn
  final TextStyle? unselectedTextStyle;

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>> {
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<T>(
          value: widget.value,
          style: AppStyle.body15RegularSecondary,
          isExpanded: true,
          icon: const SizedBox.shrink(),
          dropdownColor: AppColor.surfaceWhite,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: AppStyle.body15RegularSecondary,
            fillColor: AppColor.surfaceWhite,
            filled: true,
            contentPadding: EdgeInsets.symmetric(
              vertical: AppSizes.height.h12,
              horizontal: AppSizes.width.w16,
            ),
            suffixIcon: Padding(
              padding: EdgeInsets.symmetric(vertical: AppSizes.height.h14),
              child: SvgPicture.asset(
                AppSvgs.arrowDownSvg,
                width: AppSizes.square.r20,
                height: AppSizes.square.r20,
                color: AppColor.neutral900,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.square.r12),
              borderSide: BorderSide(
                color: AppColor.neutral200,
                width: AppSizes.square.r1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.square.r12),
              borderSide: BorderSide(
                  color: AppColor.primary, width: AppSizes.square.r1),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.square.r12),
              borderSide: BorderSide(
                  color: AppColor.accentAlert, width: AppSizes.square.r1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.square.r12),
              borderSide: BorderSide(
                  color: AppColor.accentAlert, width: AppSizes.square.r1),
            ),
            errorStyle: const TextStyle(
              height: 0,
              fontSize: 0,
            ),
          ),
          items: widget.items.map((item) {
            final label =
                widget.itemLabelBuilder?.call(item) ?? item.toString();
            final isSelected = item == widget.value;
            return DropdownMenuItem<T>(
              value: item,
              child: CustomText(
                label,
                overflow: TextOverflow.ellipsis,
                style: isSelected
                    ? (widget.selectedTextStyle ??
                        AppStyle.body15RegularSecondary.copyWith(
                          color: AppColor.textPrimary,
                        ))
                    : (widget.unselectedTextStyle ??
                        AppStyle.body15RegularSecondary.copyWith(
                          color: AppColor.neutral400,
                        )),
              ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _errorMessage = widget.validator?.call(value);
            });
            widget.onChanged?.call(value);
          },
          validator: (value) {
            final error = widget.validator?.call(value);
            setState(() {
              _errorMessage = error;
            });
            return error;
          },
        ),
        if (_errorMessage != null) ...[
          SizedBox(height: AppSizes.height.h8),
          InputError(message: _errorMessage),
        ],
      ],
    );
  }
}
