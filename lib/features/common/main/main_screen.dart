import 'package:carbooking/core/socket/socket_manager.dart';
import 'package:carbooking/data/data-source/chat_socket_ds.dart';
import 'package:carbooking/data/data-source/noti_socket_ds.dart';
import 'package:carbooking/domain/usecases/user/update_is_online_user_usecase.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/repositories/storage_repository.dart';
import 'package:carbooking/features/common/main/widgets/bottom_nav_item_widget.dart';
import 'package:carbooking/features/common/main/widgets/bottom_navigation_bar_widget.dart';
import 'package:carbooking/core/constants/app_svgs.dart';

part 'main_screen_mixin.dart';

@RoutePage()
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with MainScreenMixin {
  late UserType userType;

  @override
  void initState() {
    final StorageRepository storageRepository = di.get();
    userType = storageRepository.getProfileRole();
    registerSocket();
    super.initState();
  }

  Future<void> registerSocket() async {
    await di.get<SocketManager>().connectSocket();
  }

  final List<PageRouteInfo<dynamic>>? partnerRoutes = [
    CarBookingRoute(),
    RidePointRoute(showback: false),
    ActivityHistoryRoute(showBack: false),
    AccountRoute(),
  ];

  final List<PageRouteInfo<dynamic>>? driverRoutes = [
    AcceptTripRoute(),
    CarBookingRoute(),
    ActivityHistoryRoute(showBack: false),
    AccountRoute(),
  ];

  final List<BottomNavItem> partners = [
    BottomNavItem(iconPath: AppSvgs.navLocationIcSvg, label: 'Đặt xe'),
    BottomNavItem(iconPath: AppSvgs.navWalletIcSvg, label: 'Ví điểm'),
    BottomNavItem(iconPath: AppSvgs.navCategoryIcSvg, label: 'Hoạt động'),
    BottomNavItem(iconPath: AppSvgs.navProfileIcSvg, label: 'Tài khoản'),
  ];

  final List<BottomNavItem> drivers = [
    BottomNavItem(iconPath: AppSvgs.mdiCarConnectedIcSvg, label: 'Nhận cuốc'),
    BottomNavItem(iconPath: AppSvgs.navLocationIcSvg, label: 'Đặt xe'),
    BottomNavItem(iconPath: AppSvgs.navCategoryIcSvg, label: 'Hoạt động'),
    BottomNavItem(iconPath: AppSvgs.navProfileIcSvg, label: 'Tài khoản'),
  ];

  (List<PageRouteInfo<dynamic>>?, List<BottomNavItem>) getRoutesAndItems() {
    switch (userType) {
      case UserType.PARTNER:
        return (partnerRoutes, partners);
      case UserType.DRIVER:
        return (driverRoutes, drivers);
      case UserType.ADMIN:
        return (driverRoutes, drivers);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (routes, items) = getRoutesAndItems();

    return AutoTabsRouter(
      routes: routes ?? partnerRoutes,
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (context, child, animation) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        debugPrint('Current route: ${tabsRouter.current.name}');
        return Scaffold(
          body: child,
          bottomNavigationBar: BottomNavigationBarWidget(
            items: items,
            currentIndex: tabsRouter.activeIndex,
            onTap: tabsRouter.setActiveIndex,
          ),
        );
      },
    );
  }
}
