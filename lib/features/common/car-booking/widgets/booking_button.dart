import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:flutter/material.dart';

class BookingButton extends StatelessWidget {
  const BookingButton({
    super.key,
    this.onPressed,
  });

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      text: 'Đặt xe ngay',
      onPressed: onPressed,
    );
  }
}
