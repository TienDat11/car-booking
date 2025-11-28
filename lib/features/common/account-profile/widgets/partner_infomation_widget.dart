// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class PartnerInfomationWidget extends StatefulWidget {
  const PartnerInfomationWidget({super.key});

  @override
  State<PartnerInfomationWidget> createState() =>
      _PartnerInfomationWidgetState();
}

class _PartnerInfomationWidgetState extends State<PartnerInfomationWidget> {
  @override
  Widget build(BuildContext context) {
    return BaseView(body: CustomText('PartnerInfomationWidget'));
  }
}
