// ignore_for_file: public_member_api_docs, sort_constructors_first

// Flutter imports:
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_svg/svg.dart';

// Project imports:
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/status/status_badge_widget.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/domain/enums/account_status.dart';

class ProfileCardWidget extends StatelessWidget {
  const ProfileCardWidget({
    super.key,
    this.onPressed,
    this.accountStatus,
    required this.user,
  });
  final void Function()? onPressed;
  final AccountStatus? accountStatus;
  final UserEntity user;
  @override
  Widget build(BuildContext context) {
    return CustomCard(
      margin: EdgeInsets.all(0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSizes.square.r12),
                ),
                height: AppSizes.square.r64,
                width: AppSizes.square.r64,
                child: SvgPicture.asset(AppSvgs.nullavata),
              ),
              SizedBox(width: AppSizes.width.w12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      user.fullName,
                      style: AppStyle.heading16SemiBoldTextPrimary,
                    ),
                    SizedBox(
                      height: AppSizes.height.h4,
                    ),
                    CustomText(
                      user.phone,
                      style: AppStyle.body14Regular,
                    ),
                  ],
                ),
              ),
              if (accountStatus != null)
                StatusBadgeWidget(status: accountStatus!),
            ],
          ),
          if (onPressed != null) ...[
            SizedBox(height: AppSizes.height.h12),
            CustomButton(
              text: 'Gia hạn hoạt động',
              height: AppSizes.height.h40,
              textStyle: AppStyle.buttonSmall,
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.width.w16,
                vertical: AppSizes.height.h8,
              ),
              onPressed: onPressed,
            )
          ]
        ],
      ),
    );
  }
}
