import 'package:carbooking/domain/repositories/noti_socket_repository.dart';

class OnReloadDataUsecase {
  final NotiSocketRepository notiSocketRepository;

  OnReloadDataUsecase(this.notiSocketRepository);

  Stream<bool> call() => notiSocketRepository.notificationsOnReloadData$();
}
