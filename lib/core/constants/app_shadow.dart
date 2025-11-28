// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';

class AppShadow {
  AppShadow._();
  static BoxShadow medium = BoxShadow(
    color: AppColor.black.withOpacity(0.1),
    blurRadius: 16,
    offset: const Offset(0, 0),
  );
  static BoxShadow light = BoxShadow(
    color: AppColor.black.withOpacity(0.05),
    blurRadius: 12,
    offset: const Offset(0, 0),
  );
}
