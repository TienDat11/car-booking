import 'package:carbooking/data/request/notification/notification_req.dart';
import 'package:carbooking/domain/entities/notification/notification_entity.dart';
import 'package:flutter/material.dart';

abstract class NotiSocketRepository {
  Future<void> showUserNotifications(NotificationReq req);
  Future<void> markReadNotifications(List<String> ids);
  Stream<List<NotificationEntity>> notifications$();
  Stream<bool> notificationsOnReloadData$();
}
