import 'package:carbooking/domain/entities/wallet/wallet_history_entity.dart';
import 'package:carbooking/domain/enums/wallet_transaction_type.dart';
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';

class TransactionItemCard extends StatelessWidget {
  final WalletHistoryEntity walletTransaction;

  const TransactionItemCard({
    super.key,
    required this.walletTransaction,
  });

  @override
  Widget build(BuildContext context) {
    final WalletTransactionType type = walletTransaction.type;
    final bool isPositive = type.isIncrease;
    final String title = type.buildDynamicTitle(walletTransaction);

    // Nếu point null thì mặc định 0
    final int pointValue = walletTransaction.point ?? 0;

    final String pointStr = '${isPositive ? '+' : '-'} $pointValue điểm';
    final Color pointColor = isPositive ? AppColor.primary : AppColor.textPrimary;

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomIcon(
              path: type.icon,
              size: AppSizes.square.r32,
            ),
            SizedBox(width: AppSizes.width.w12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    title,
                    style: AppStyle.body15RegularTextPrimary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: AppSizes.height.h4),
                  CustomText(
                    DatetimeUtils.formatDateTime(walletTransaction.createdAt),
                    style: AppStyle.body12RegularPrimary,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSizes.width.w12),
            CustomText(
              pointStr,
              style: AppStyle.heading16SemiBoldPrimary.copyWith(color: pointColor),
            ),
          ],
        ),
        const CustomDivider(),
      ],
    );
  }
}
