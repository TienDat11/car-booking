part of 'storage_usecase.dart';

class SetAccessTokenUseCase {
  final StorageRepository repository;

  SetAccessTokenUseCase({required this.repository});

  void call(String accessToken) {
    repository.setAccessToken(accessToken);
  }
}
