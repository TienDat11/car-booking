part of 'auth_usecase.dart';

class ForgotPasswordRequestUseCase {
  final AuthRepository authRepository;

  ForgotPasswordRequestUseCase({required this.authRepository});

  Future<void> call(ForgotPasswordRequestBody request) {
    return authRepository.forgotPasswordRequest(request);
  }
}
