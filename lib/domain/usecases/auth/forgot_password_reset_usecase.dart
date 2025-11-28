part of 'auth_usecase.dart';

class ForgotPasswordResetUseCase {
  final AuthRepository authRepository;

  ForgotPasswordResetUseCase({required this.authRepository});

  Future<void> call(ForgotPasswordResetBody request) {
    return authRepository.forgotPasswordReset(request);
  }
}
