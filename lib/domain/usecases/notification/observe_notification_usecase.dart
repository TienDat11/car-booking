import 'package:carbooking/domain/entities/notification/notification_entity.dart';
import 'package:carbooking/domain/repositories/noti_socket_repository.dart';

class ObserveNotificationUsecase {
  final NotiSocketRepository repo;
  ObserveNotificationUsecase(this.repo);

  Stream<List<NotificationEntity>> call() => repo.notifications$();
}
