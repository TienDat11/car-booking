import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/utils/validator_utils.dart';
import 'package:carbooking/features/common/car-booking/widgets/booking_input.dart';
import 'package:flutter/material.dart';

class PhoneInput extends StatelessWidget {
  const PhoneInput({
    super.key,
    required this.phoneController,
  });

  final TextEditingController phoneController;

  @override
  Widget build(BuildContext context) {
    return BookingInput(
      controller: phoneController,
      icon: AppSvgs.profileIcSvg,
      hintText: 'Nhập số điện thoại khách hàng',
      textInputType: TextInputType.phone,
      validator: ValidateUtils.validatePhoneNumber,
    );
  }
}
