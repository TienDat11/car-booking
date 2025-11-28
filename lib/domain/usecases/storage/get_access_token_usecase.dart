part of 'storage_usecase.dart';

class GetAccessTokenUseCase {
  final StorageRepository storageRepository;

  GetAccessTokenUseCase({required this.storageRepository});

  String? call() {
    return storageRepository.getAccessToken();
  }
}
