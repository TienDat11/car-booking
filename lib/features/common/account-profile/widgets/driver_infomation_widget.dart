// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class DriverInfomationWidget extends StatefulWidget {
  const DriverInfomationWidget({super.key});

  @override
  State<DriverInfomationWidget> createState() => _DriverInfomationWidgetState();
}

class _DriverInfomationWidgetState extends State<DriverInfomationWidget> {
  @override
  Widget build(BuildContext context) {
    return BaseView(body: CustomText('PartnerInfomationWidget'));
  }
}
