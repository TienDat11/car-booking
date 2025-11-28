// Flutter imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/domain/enums/trip_status.dart'; // dùng TripStatus
import 'package:carbooking/domain/enums/wallet_transaction_type.dart';
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/constants/constants.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';

class ActivityHistoryItemWidget extends StatelessWidget {
  const ActivityHistoryItemWidget({
    super.key,
    required this.title,
    required this.time,
    required this.status,
    this.points,
    this.onTap,
    required this.walletTransaction,
  });

  final String? title;
  final DateTime? time;
  final TripStatus? status;
  final String? points;
  final WalletTransactionType walletTransaction;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final bool isPositive = walletTransaction.isIncrease;
    final String pointStr = '${isPositive ? '+' : '-'}${points ?? '0'} điểm';
    final Color pointColor = isPositive ? AppColor.primary : AppColor.black;

    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          CustomIcon(
            path: walletTransaction.icon,
            size: AppSizes.square.r32,
          ),
          SizedBox(width: AppSizes.width.w12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  title ?? Constants.kEmpty,
                  style: AppStyle.body15RegularTextPrimary,
                ),
                SizedBox(height: AppSizes.height.h4),
                CustomText(
                  time != null
                      ? DatetimeUtils.formatDateTime(time!)
                      : Constants.kEmpty,
                  style: AppStyle.body12RegularPrimary,
                ),
              ],
            ),
          ),
          SizedBox(width: AppSizes.width.w12),
          if (status != null)
            CustomText(
              status == TripStatus.completed && points != null
                  ? pointStr
                  : status!.displayText,
              style: status == TripStatus.completed && points != null
                  ? status!.displayStyle.copyWith(color: pointColor)
                  : status!.displayStyle,
            ),
        ],
      ),
    );
  }
}
