// Flutter imports:
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';

class AuthBottomBar extends StatelessWidget {
  const AuthBottomBar({
    super.key,
    required this.buttonText,
    this.onPressed,
    this.questionText,
    this.actionText,
    this.onActionTap,
    this.icon,
  });

  final String buttonText;
  final VoidCallback? onPressed;
  final String? questionText;
  final String? actionText;
  final VoidCallback? onActionTap;
  final String? icon;

  @override
  Widget build(BuildContext context) {
    return CustomBottomBar(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomButton(
            text: buttonText,
            onPressed: onPressed,
            icon: icon,
          ),
          if (onActionTap != null) ...[
            SizedBox(height: AppSizes.height.h16),
            RichText(
              text: TextSpan(
                text: questionText,
                style: AppStyle.body15RegularSecondary,
                children: [
                  TextSpan(
                    text: actionText,
                    style: AppStyle.heading15SemiBoldAccentAlert,
                    recognizer: TapGestureRecognizer()..onTap = onActionTap,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
