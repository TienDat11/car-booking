// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/features/common/main/widgets/bottom_nav_item_widget.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_shadow.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/extensions/build_context_extension.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<BottomNavItem> items;

  const BottomNavigationBarWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.screenWidth,
      height: AppSizes.height.h90,
      padding: EdgeInsets.symmetric(horizontal: AppSizes.width.w12),
      decoration: BoxDecoration(
        color: AppColor.surfaceWhite,
        boxShadow: [AppShadow.light],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(items.length, (index) {
          final item = items[index];
          return BottomNavItemWidget(
            iconPath: item.iconPath,
            label: item.label,
            isSelected: index == currentIndex,
            onTap: () => onTap(index),
          );
        }),
      ),
    );
  }
}
