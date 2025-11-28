// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/domain/enums/auth_screen_type.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';

class RoleBarWidget extends StatelessWidget {
  const RoleBarWidget(
      {super.key, required this.authScreenType, this.onContinuePressed});
  final AuthScreenType authScreenType;
  final void Function()? onContinuePressed;
  @override
  Widget build(BuildContext context) {
    return CustomBottomBar(
      child: CustomButton(text: 'Tiếp tục', onPressed: onContinuePressed),
    );
  }
}
