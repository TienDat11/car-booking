import 'dart:async';

import 'package:carbooking/core/widgets/common/custom_timer_badge.dart';
import 'package:flutter/material.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:carbooking/core/widgets/button/custom_outline_button.dart';
import 'package:carbooking/core/widgets/common/pickup_dropoff_widget.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:carbooking/core/widgets/text/text_row_space_widget.dart';

class AdminRideNowPopup extends StatefulWidget {
  const AdminRideNowPopup(
      {super.key,
      required this.pickupName,
      required this.pickupAddress,
      required this.dropoffAddress,
      required this.vehicleType,
      required this.phoneNumber,
      this.onAcceptTrip,
      this.onSkipTrip});
  final String pickupName;
  final String pickupAddress;
  final String dropoffAddress;
  final String vehicleType;
  final String phoneNumber;
  final VoidCallback? onAcceptTrip;
  final VoidCallback? onSkipTrip;
  @override
  State<AdminRideNowPopup> createState() => _AdminRideNowPopupState();
}

class _AdminRideNowPopupState extends State<AdminRideNowPopup> {
  late Timer _timer;
  int _secondsRemaining = 15;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        _timer.cancel();
        if (mounted) {
          Navigator.of(context).pop(); // Tự động tắt popup
        }
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomText('CUỐC XE MỚI', style: AppStyle.heading20BoldTextPrimary),
        SizedBox(height: AppSizes.height.h16),
        CustomTimerBadge(
          initialDuration: const Duration(
            seconds: 115,
          ),
        ),
        SizedBox(height: AppSizes.height.h16),
        PickupDropoffWidget(
          pickupName: widget.pickupName,
          pickupAddress: widget.pickupAddress,
          dropoffAddress: widget.dropoffAddress,
        ),
        CustomDivider(height: AppSizes.height.h32),
        TextRowSpaceWidget(
          leftText: 'Loại xe',
          leftTextStyle: AppStyle.heading15SemiBoldSecondary,
          rightText: widget.vehicleType,
          rightTextStyle: AppStyle.body15RegularTextPrimary,
        ),
        SizedBox(height: AppSizes.height.h16),
        TextRowSpaceWidget(
          leftText: 'Số điện thoại',
          leftTextStyle: AppStyle.heading15SemiBoldSecondary,
          rightText: widget.phoneNumber,
          rightTextStyle: AppStyle.heading15SemiBoldTextPrimary,
        ),
        SizedBox(height: AppSizes.height.h16),
        Row(
          children: [
            Flexible(
              child: CustomOutlinedButton(
                text: 'Chuyển cuốc',
                onPressed: () {
                  widget.onSkipTrip!();
                },
              ),
            ),
            SizedBox(width: AppSizes.width.w16),
            Flexible(
              child: CustomButton(
                text: 'Nhận cuốc',
                onPressed: () {
                  _timer.cancel(); // hủy đếm ngược nếu bấm
                  if (widget.onAcceptTrip != null) {
                    widget.onAcceptTrip!();
                  }
                },
              ),
            )
          ],
        )
      ],
    );
  }
}
