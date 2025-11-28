import 'package:carbooking/domain/repositories/storage_repository.dart';
import 'package:carbooking/domain/repositories/user_repository.dart';

class ClearStorageUsecase {
  final StorageRepository _storageRepository;

  ClearStorageUsecase({required StorageRepository storageRepository}) : _storageRepository = storageRepository;
  void call() {
   _storageRepository.clear();
  }
}