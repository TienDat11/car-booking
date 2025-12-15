import 'dart:async';
import 'package:flutter/material.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class CustomTimerBadge extends StatefulWidget {
  const CustomTimerBadge({
    super.key,
    this.iconPath = AppSvgs.clockIcSvg,
    this.initialDuration,
    this.targetDateTime,
    this.backgroundColor = AppColor.accentAlert,
    this.foregroundColor = AppColor.white,
    this.padding,
    this.radius,
    this.iconSize,
    this.gap,
    this.textStyle,
    this.onTimerEnd,
  });

  /// Nếu có thời gian kết thúc cụ thể → ưu tiên dùng targetDateTime
  final DateTime? targetDateTime;

  /// Hoặc thời lượng đếm ngược thủ công (nếu không có targetDateTime)
  final Duration? initialDuration;

  final VoidCallback? onTimerEnd;
  final String iconPath;
  final Color backgroundColor;
  final Color foregroundColor;
  final EdgeInsets? padding;
  final double? radius;
  final double? iconSize;
  final double? gap;
  final TextStyle? textStyle;

  @override
  State<CustomTimerBadge> createState() => _CustomTimerBadgeState();
}

class _CustomTimerBadgeState extends State<CustomTimerBadge> {
  Timer? _timer;
  late int _remainingSeconds;

  @override
  void initState() {
    super.initState();
    _initializeTimer();
  }

  void _initializeTimer() {
    Duration duration;

    if (widget.targetDateTime != null) {
      duration = widget.targetDateTime!.difference(DateTime.now());
      if (duration.isNegative) duration = Duration.zero;
    } else {
      duration = widget.initialDuration ?? const Duration(minutes: 10);
    }

    _remainingSeconds = duration.inSeconds;
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final diff = widget.targetDateTime?.difference(DateTime.now());
      if (widget.targetDateTime != null && diff != null) {
        _remainingSeconds = diff.inSeconds;
      } else {
        _remainingSeconds--;
      }

      if (_remainingSeconds <= 0) {
        timer.cancel();
        widget.onTimerEnd?.call();
        _remainingSeconds = 0;
      }

      if (mounted) setState(() {});
    });
  }

  @override
  void didUpdateWidget(CustomTimerBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    bool shouldReinitialize = false;

    if (widget.targetDateTime != oldWidget.targetDateTime) {
      shouldReinitialize = true;
    } else if (widget.initialDuration != oldWidget.initialDuration) {
      shouldReinitialize = true;
    }

    if (shouldReinitialize) {
      _initializeTimer();
    }
  }

  String get formattedTime {
    final minutes = _remainingSeconds ~/ 60;
    final seconds = _remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  Color get currentTextColor {
    if (_remainingSeconds <= 60) return AppColor.accentAlert;
    return widget.foregroundColor;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: widget.padding ??
          EdgeInsets.symmetric(
            horizontal: AppSizes.width.w12,
            vertical: AppSizes.height.h8,
          ),
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius:
            BorderRadius.circular(widget.radius ?? AppSizes.square.r16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIcon(
            path: widget.iconPath,
            size: widget.iconSize ?? AppSizes.square.r24,
            color: currentTextColor,
          ),
          SizedBox(width: widget.gap ?? AppSizes.width.w12),
          CustomText(
            formattedTime,
            style: (widget.textStyle ?? AppStyle.heading18SemiBoldPrimary)
                .copyWith(color: currentTextColor),
          ),
        ],
      ),
    );
  }
}
