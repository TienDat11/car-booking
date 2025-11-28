import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/domain/repositories/storage_repository.dart';

abstract class SocketTokenProvider {
  Future<String?> getToken();
  Future<String?> refreshToken();
  void setToken(String token);
}

class StorageTokenProvider implements SocketTokenProvider {
  @override
  Future<String?> getToken() async {
    return di.get<StorageRepository>().getAccessToken();
  }

  @override
  Future<String?> refreshToken() async {
    return di.get<StorageRepository>().getRefreshToken();
  }

  @override
  void setToken(String token) {
    return di.get<StorageRepository>().setAccessToken(token);
  }
}
