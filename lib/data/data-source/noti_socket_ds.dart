import 'dart:async';
import 'dart:convert';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/socket/socket_client.dart';
import 'package:carbooking/core/socket/socket_event.dart';
import 'package:carbooking/core/utils/log_utils.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/data/model/notification-model/notification_model.dart';
import 'package:carbooking/data/request/notification/notification_req.dart';
import 'package:carbooking/domain/enums/notification_type.dart';
import 'package:carbooking/domain/enums/transaction_type.dart';
import 'package:flutter/material.dart';

class NotificationSocketHandler {
  final _showNotificationsCtrl =
      StreamController<List<NotificationModel>>.broadcast();
  final _markResultsCtrl = StreamController<Map<String, dynamic>>.broadcast();
  final _newCountCtrl = StreamController<int>.broadcast();
  final _onReloadDta = StreamController<bool>.broadcast();

  Stream<List<NotificationModel>> get notifications$ =>
      _showNotificationsCtrl.stream;
  Stream<Map<String, dynamic>> get markResults$ => _markResultsCtrl.stream;
  Stream<int> get newNotificationCount$ => _newCountCtrl.stream;
  Stream<bool> get onReloadData => _onReloadDta.stream;

  void registerEvents(SocketClient socketClient) {
    debugPrint('[SOCKET] Registering notification events');
    // Xóa các listener cũ trước khi đăng ký lại
    socketClient.off(NotiEvents.userNotifications);
    socketClient.off(NotiEvents.markNotificationResults);
    socketClient.off(NotiEvents.newNotificationCount);
    socketClient.off(NotiEvents.newNotification);
    debugPrint('[SOCKET] Cleared old notification event listeners');

    // Sự kiện nhận về list thông báo
    socketClient.on(NotiEvents.userNotifications, (data) {
      debugPrint('[SOCKET] Received user notifications: $data');
      final List<dynamic>? notifications = data['data'];
      if (notifications != null) {
        List<NotificationModel> parsedNotifications = [];

        for (int i = 0; i < notifications.length; i++) {
          var e = notifications[i];

          // Log raw data
          debugPrint(
              '[SOCKET] Notification #$i raw: $e (type: ${e.runtimeType})');

          try {
            // Nếu e là Map nhưng field 'data' là String, parse JSON
            if (e is Map<String, dynamic> && e['data'] is String) {
              e = Map<String, dynamic>.from(e);
              e['data'] = jsonDecode(e['data']);
              debugPrint('[SOCKET] Notification #$i parsed data: ${e['data']}');
            }

            // Parse vào model
            parsedNotifications
                .add(NotificationModel.fromJson(Map<String, dynamic>.from(e)));
          } catch (err, st) {
            debugPrint('[SOCKET] Error parsing notification #$i: $err');
            debugPrint('$st');
          }
        }

        _showNotificationsCtrl.add(parsedNotifications);
        debugPrint(
            '[SOCKET] Processed ${parsedNotifications.length} notifications');
      } else {
        debugPrint('[SOCKET] No notifications data received');
      }
    });

    // Sự kiện nhận về kết quả đánh dấu thông báo
    socketClient.on(NotiEvents.markNotificationResults, (data) {
      debugPrint('[SOCKET] Received mark notification results: $data');
      _markResultsCtrl.add(Map<String, dynamic>.from(data));
    });
    // Sự kiện nhận về số thông báo mới
    socketClient.on(NotiEvents.newNotificationCount, (data) {
      debugPrint('[SOCKET] Received new notification count: $data');
      final count =
          (data is num) ? data.toInt() : int.tryParse(data.toString()) ?? 0;
      _newCountCtrl.add(count);
      debugPrint('[SOCKET] Processed new notification count: $count');
    });
    // Sự kiện nhận thông báo mới
    socketClient.on(NotiEvents.newNotification, (data) {
      debugPrint('[SOCKET] Received new notification raw data: $data');
      try {
        if (data != null) {
          _onReloadDta.add(true);
        }
      } catch (e) {
        debugPrint('[SOCKET][ERROR] Failed to parse notifications: $data');
      }
    });
  }

  void showUserNotifications(SocketClient socketClient, NotificationReq req) {
    debugPrint(
        '[SOCKET] Emitting showUserNotifications with request: ${req.toJson()}');
    socketClient.emit(NotiEvents.showUserNotification, req.toJson());
  }

  void markReadNotifications(SocketClient socketClient, List<String> ids) {
    debugPrint('[SOCKET] Emitting markReadNotifications with IDs: $ids');
    socketClient.emit(NotiEvents.markReadNotifications, ids);
  }

  void dispose() {
    debugPrint('[SOCKET] Disposing NotificationSocketHandler');
  }
}
