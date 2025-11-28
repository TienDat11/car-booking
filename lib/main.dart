import 'dart:io';

import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/constants/constants.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/socket/socket_manager.dart';
import 'package:carbooking/core/utils/notification_sound_utils.dart';
import 'package:carbooking/domain/enums/notification_icon_type.dart';
import 'package:carbooking/domain/enums/notification_type.dart';
import 'package:carbooking/domain/repositories/storage_repository.dart';
import 'package:carbooking/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_fonts.dart';
import 'package:carbooking/generated/l10n.dart';
import 'package:carbooking/core/utils/notification_utils.dart';
import 'package:carbooking/core/utils/permission_utils.dart';
import 'package:carbooking/core/utils/toast_utils.dart';

// Background handler
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  await NotificationUtils.showNotification(message);
}

enum Flavor {
  development("development"),
  production("production");

  const Flavor(this.value);

  final String value;
}

Future<void> main() async {
  await initial();
  runApp(GlassesApplication());
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> initial() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await dotenv.load(fileName: ".env");
  await setupLocator();

  // Cấu hình background handler
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Xin quyền
  await PermissionManager.requestAllPermissions();
  await FirebaseMessaging.instance.requestPermission();

  // Khởi tạo notification
  await NotificationUtils.initialize();

  // Lấy FCM token
  if (Platform.isAndroid) {
    String? token = await FirebaseMessaging.instance.getToken();
    print("FCM Token (Android): $token");
  } else {
    print("Not Android, skip FCM token fetch.");
  }

  // Foreground notifications
  FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    final notifi = message.data;
    print('Notification FCM: $notifi');
    await NotificationUtils.showNotification(message);

    final notiIconType = NotificationIconType.fromValue(notifi['iconType']);

    ToastUtils.showTopNotification(
      icon: notiIconType.icon,
      onTap: () {
        _handleMessage(message);
      },
      title: notifi['title'],
      subTitle: notifi['body'],
    );
  });

  // App từ terminated state mở từ notification
  final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
  if (initialMessage != null) {
    _handleMessage(initialMessage);
  }

  // Nhấn thông báo khi app background
  FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
}

// Handle navigation when user taps notification
Future<void> _handleMessage(RemoteMessage message) async {
  final notifi = message.data;
  final notiType = NotificationType.fromValue(notifi['type']);
  final router = di.get<AppRouter>();
  await Future.microtask(() async {
    switch (notiType) {
      case NotificationType.plus:
      case NotificationType.minus:
      case NotificationType.wallet:
      case NotificationType.deposit:
        await router.push(RidePointDetailRoute(transactionId: notifi['data']));
        break;
      case NotificationType.airport:
      case NotificationType.tour:
      case NotificationType.instant:
        await router.push(ActivityTripDetailRoute(tripId: notifi['data']));
        break;
      case NotificationType.chat:
        await router.push(ChatDetailRoute(roomId: notifi['data']));
        break;
      case NotificationType.listDeposit:
        await router.push(const AvailableDepositTripRoute());
        break;
      default:
        print("⚠️ Không xác định loại thông báo: ${notifi['iconType']}");
    }
  });
}

class GlassesApplication extends StatelessWidget {
  final AppRouter _appRouter = di.get<AppRouter>();

  GlassesApplication({super.key});

  @override
  Widget build(BuildContext context) {
    ToastUtils.navigatorKey = _appRouter.navigatorKey;
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          builder: DevicePreview.appBuilder,
          useInheritedMediaQuery: true,
          locale: const Locale('vi', 'VN'),
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          routerDelegate: _appRouter.delegate(),
          routeInformationParser: _appRouter.defaultRouteParser(),
          routeInformationProvider: _appRouter.routeInfoProvider(),
          theme: ThemeData(
            fontFamily: AppFonts.gSFProDisplay,
            colorScheme: ColorScheme.fromSeed(seedColor: AppColor.primary),
            useMaterial3: true,
          ),
        );
      },
    );
  }
}
