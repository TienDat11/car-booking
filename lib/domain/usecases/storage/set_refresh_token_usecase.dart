part of 'storage_usecase.dart';

class SetRefreshTokenUseCase {
  final StorageRepository repository;

  SetRefreshTokenUseCase({required this.repository});

  void call(String refreshToken) {
    repository.setRefreshToken(refreshToken);
  }
}
