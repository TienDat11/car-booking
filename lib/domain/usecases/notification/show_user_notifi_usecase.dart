import 'package:carbooking/data/request/notification/notification_req.dart';
import 'package:carbooking/domain/repositories/noti_socket_repository.dart';

class ShowUserNotifiUsecase {
  final NotiSocketRepository _repo;
  ShowUserNotifiUsecase(this._repo);

  Future<void> call(NotificationReq req) async {
    return _repo.showUserNotifications(req);
  }
}
