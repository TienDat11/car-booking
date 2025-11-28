// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({
    super.key,
    required TabController tabController,
    required this.tabTitle,
  }) : _tabController = tabController;

  final TabController _tabController;
  final List<String> tabTitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColor.surfaceWhite,
      child: TabBar(
        controller: _tabController,
        overlayColor: WidgetStatePropertyAll<Color>(
          AppColor.primary.withOpacity(0.2),
        ),
        unselectedLabelStyle: AppStyle.body14RegularPrimary2,
        labelStyle: AppStyle.k14SemiBoldActive,
        labelPadding: EdgeInsets.symmetric(
            vertical: AppSizes.height.h12, horizontal: AppSizes.width.w12),
        indicatorWeight: AppSizes.square.r4,
        indicatorColor: AppColor.primary,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerHeight: 0,
        tabs: tabTitle.map((title) => CustomText(title, textAlign: TextAlign.center)).toList(),
      ),
    );
  }
}
