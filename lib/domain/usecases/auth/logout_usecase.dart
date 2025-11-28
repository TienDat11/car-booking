import 'package:carbooking/data/data-source/noti_socket_ds.dart';
import 'package:carbooking/domain/repositories/auth_repository.dart';
import 'package:carbooking/domain/repositories/storage_repository.dart';
import 'package:carbooking/core/socket/socket_manager.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class LogoutUsecase {
  final StorageRepository storageRepository;
  final SocketManager socketManager;
  final AuthRepository authRepository;

  LogoutUsecase(
      {required this.storageRepository,
      required this.socketManager,
      required this.authRepository});

  Future<void> call() async {
    try {
      // await authRepository.logout();
      await socketManager.disconnectOnLogout();

      await FirebaseMessaging.instance.deleteToken();
      print("[FCM] Token deleted on logout");
    } finally {
      await storageRepository.clear();
    }
  }
}
