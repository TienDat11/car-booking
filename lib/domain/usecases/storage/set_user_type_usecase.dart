part of 'storage_usecase.dart';

class SetUserTypeUseCase {
  final StorageRepository storageRepository;

  SetUserTypeUseCase({
    required this.storageRepository,
  });

  Future<bool> call(UserType userType) async {
    try {
      storageRepository.setProfileRole(userType);
      return true;
    } catch (e) {
      debugPrint(e.toString());
      return false;
    }
  }
}
