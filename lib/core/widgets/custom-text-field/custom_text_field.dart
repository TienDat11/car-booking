import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/error/input_error.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField(
      {super.key,
      this.suffixIcon,
      this.hintText,
      this.controller,
      this.textInputAction,
      this.textInputType,
      this.onTap,
      this.isPassword = false,
      this.onTapSuffixIcon,
      this.textStyle,
      this.errorMessage,
      this.guidanceMessage,
      this.validator,
      this.onChanged,
      this.focusNode,
      this.autovalidateMode,
      this.enabled = true,
      this.autofocus = false,
      this.onClear});

  final String? suffixIcon;
  final String? hintText;
  final TextEditingController? controller;
  final TextInputAction? textInputAction;
  final TextInputType? textInputType;
  final void Function()? onTap;
  final bool isPassword;
  final void Function()? onTapSuffixIcon;
  final TextStyle? textStyle;
  final String? errorMessage;
  final String? guidanceMessage;
  final FormFieldValidator<String>? validator;
  final void Function(String)? onChanged;
  final FocusNode? focusNode;
  final bool enabled;
  final AutovalidateMode? autovalidateMode;
  final bool autofocus;
  final VoidCallback? onClear;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;
  String? _validationError;

  @override
  void initState() {
    super.initState();
    widget.controller?.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          autovalidateMode: widget.autovalidateMode,
          autofocus: widget.autofocus,
          enabled: widget.enabled,
          focusNode: widget.focusNode,
          controller: widget.controller,
          onTap: widget.onTap,
          inputFormatters: widget.textInputType == TextInputType.number
              ? [FilteringTextInputFormatter.digitsOnly]
              : null,
          obscureText: widget.isPassword ? _obscureText : false,
          obscuringCharacter: '*',
          onChanged: widget.onChanged,
          textInputAction: widget.textInputAction ?? TextInputAction.next,
          keyboardType: widget.isPassword
              ? TextInputType.visiblePassword
              : widget.textInputType ?? TextInputType.text,
          style: AppStyle.body15RegularSecondary.copyWith(
            color: AppColor.textPrimary,
          ),
          cursorColor: AppColor.primary,
          validator: (value) {
            if (widget.validator != null) {
              final error = widget.validator!(value);
              WidgetsBinding.instance.addPostFrameCallback((_) {
                setState(() {
                  _validationError = error;
                });
              });
              return error;
            }
            return null;
          },
          decoration: InputDecoration(
            hintStyle: widget.textStyle ?? AppStyle.body15RegularSecondary,
            hintText: widget.hintText,
            contentPadding: EdgeInsets.symmetric(
              vertical: AppSizes.height.h12,
              horizontal: AppSizes.width.w16,
            ),
            suffixIcon: _buildSuffixIcon(),
            filled: true,
            fillColor: AppColor.surfaceWhite,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.square.r12),
              borderSide: BorderSide(
                  color: AppColor.neutral200, width: AppSizes.square.r1),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.square.r12),
              borderSide: BorderSide(
                  color: AppColor.neutral200, width: AppSizes.square.r1),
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
        ),
        if (_validationError == null &&
            widget.guidanceMessage != null &&
            widget.guidanceMessage!.isNotEmpty) ...[
          SizedBox(height: AppSizes.height.h8),
          InputError(
            message: widget.guidanceMessage!,
            isError: false,
          ),
        ],
        if (_validationError != null && _validationError!.isNotEmpty) ...[
          SizedBox(height: AppSizes.height.h8),
          InputError(
            message: _validationError!,
            isError: true,
          ),
        ] else if (widget.errorMessage != null &&
            widget.errorMessage!.isNotEmpty) ...[
          SizedBox(height: AppSizes.height.h8),
          InputError(
            message: widget.errorMessage!,
            isError: true,
          ),
        ]
      ],
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.isPassword) {
      return GestureDetector(
        onTap: () {
          setState(() {
            _obscureText = !_obscureText;
          });
          if (widget.onTapSuffixIcon != null) {
            widget.onTapSuffixIcon!();
          }
        },
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSizes.width.w14),
          child: SvgPicture.asset(
            _obscureText ? AppSvgs.hideIcSvg : AppSvgs.showIcSvg,
            width: AppSizes.square.r20,
            height: AppSizes.square.r20,
            color: AppColor.neutral900,
          ),
        ),
      );
    } else if (widget.onClear != null && 
               widget.controller != null && 
               widget.controller!.text.isNotEmpty) {
      return GestureDetector(
        onTap: () {
          widget.controller!.clear();
          widget.onClear?.call();
        },
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSizes.width.w14),
          child: Icon(
            Icons.close_rounded,
            color: AppColor.primary,
            size: AppSizes.square.r20,
          ),
        ),
      );
    } else if (widget.suffixIcon != null) {
      return GestureDetector(
        onTap: widget.onTapSuffixIcon,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSizes.width.w14),
          child: SvgPicture.asset(
            widget.suffixIcon!,
            color: AppColor.neutral900,
            width: AppSizes.square.r20,
            height: AppSizes.square.r20,
          ),
        ),
      );
    }
    return null;
  }
}
