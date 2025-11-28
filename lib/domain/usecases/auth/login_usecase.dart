part of 'auth_usecase.dart';

class LoginUseCase {
  final AuthRepository authRepository;
  final StorageRepository storageRepository;

  LoginUseCase({required this.authRepository, required this.storageRepository});

  Future<AuthTokensEntity> call(LoginBody body) {
    final userType = storageRepository.getProfileRole();
    return authRepository.login(body, userType);
  }
}
