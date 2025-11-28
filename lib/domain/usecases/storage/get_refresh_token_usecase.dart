part of 'storage_usecase.dart';

class GetRefreshTokenUseCase {
  final StorageRepository repository;

  GetRefreshTokenUseCase({required this.repository});

  String? call() {
    return repository.getRefreshToken();
  }
}
