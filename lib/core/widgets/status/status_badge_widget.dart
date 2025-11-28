// Flutter imports:
import 'package:flutter/widgets.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/domain/enums/account_status.dart';

class AccountStatusConfig {
  final String label;
  final Color backgroundColor;
  final Color textColor;

  const AccountStatusConfig({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });
}

class StatusBadgeWidget extends StatelessWidget {
  final AccountStatus status;

  const StatusBadgeWidget({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final config = AccountStatusConfig(
      label: status.title,
      backgroundColor: status.backgroundColor ?? AppColor.surfaceGrey,
      textColor: status.textColor ?? AppColor.textPrimary,
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: config.backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: CustomText(
        config.label,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: config.textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
