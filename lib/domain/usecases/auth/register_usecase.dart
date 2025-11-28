part of 'auth_usecase.dart';

class RegisterUseCase {
  final AuthRepository authRepository;

  RegisterUseCase({required this.authRepository});

  Future<AuthTokensEntity> call(RegisterBody request) {
    return authRepository.register(request);
  }
}
