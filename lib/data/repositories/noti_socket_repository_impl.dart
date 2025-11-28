import 'package:carbooking/core/socket/socket_client.dart';
import 'package:carbooking/core/socket/socket_event.dart';
import 'package:carbooking/data/request/notification/notification_req.dart';
import 'package:carbooking/domain/entities/notification/notification_entity.dart';
import 'package:carbooking/domain/repositories/noti_socket_repository.dart';

class NotiSocketRepositoryImpl implements NotiSocketRepository {
  final SocketClient client;

  NotiSocketRepositoryImpl(this.client);

  @override
  Future<void> markReadNotifications(List<String> ids) async {
    client.notificationDs.markReadNotifications(client, ids);
  }

  @override
  Future<void> showUserNotifications(NotificationReq req) async {
    client.notificationDs.showUserNotifications(client, req);
  }

  @override
  Stream<List<NotificationEntity>> notifications$() {
    return client.notificationDs.notifications$
        .map((list) => list.map((e) => e.toEntity()).toList());
  }

  Stream<Map<String, dynamic>> markResults$() {
    return client.notificationDs.markResults$;
  }

  Stream<int> newNotificationCount$() {
    return client.notificationDs.newNotificationCount$;
  }

  @override
  Stream<bool> notificationsOnReloadData$() {
    return client.notificationDs.onReloadData;
  }
}
