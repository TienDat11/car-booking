import 'dart:io';
import 'package:carbooking/core/utils/notification_sound_utils.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationUtils {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    WidgetsFlutterBinding.ensureInitialized();

    // Cấu hình cho Android
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // Cấu hình cho iOS
    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    // Cấu hình tổng quát
    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    // Khởi tạo plugin
    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        // Xử lý khi người dùng nhấn vào thông báo
        print('Thông báo được nhấn: ${response.payload}');
        // Thêm logic điều hướng nếu cần, ví dụ:
        // AppRouter().navigateTo(context, '/some-route');
      },
    );

    // Tạo channel cho Android (cần cho Android 8.0+)
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel', // ID của channel
      'High Importance Notifications', // Tên channel
      description: 'Channel cho thông báo quan trọng',
      importance: Importance.max,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('notification'),
    );

    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  // Hiển thị thông báo khi nhận được từ FCM
  static Future<void> showNotification(RemoteMessage message) async {
    final notification = message.notification;
    final data = message.data;

    final String? title = notification?.title ?? data['title'];
    final String? body = notification?.body ?? data['body'];

    print('🔔 showNotification called');
    print('🔔 title=$title, body=$body');

    if (title == null && body == null) {
      print('⚠️ Không có title/body => bỏ qua');
      return;
    }

    // Kiểm tra trạng thái app
    final appState = WidgetsBinding.instance.lifecycleState;

    // Nếu app đang mở → chỉ phát âm thanh, không show notification
    if (appState == AppLifecycleState.resumed) {
      print(
          '📱 App đang foreground → chỉ phát âm thanh, không hiển thị notification');
      await playNotificationSound();
      return;
    }

    // Cấu hình chi tiết cho Android & iOS
    final androidDetails = AndroidNotificationDetails(
      'high_importance_channel',
      'High Importance Notifications',
      channelDescription: 'Channel cho thông báo quan trọng',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('notification'),
    );

    final iosDetails = DarwinNotificationDetails(sound: 'notification.aiff');

    final platformDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    // Hiển thị notification hệ thống
    try {
      await _notificationsPlugin.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title,
        body,
        platformDetails,
      );
      print('✅ Notification hiển thị trong system tray');
    } catch (e) {
      print('❌ Lỗi khi hiển thị notification: $e');
    }
  }
}
