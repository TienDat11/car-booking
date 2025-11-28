part of 'auth_usecase.dart';

class ForgotPasswordVerifyUseCase {
  final AuthRepository authRepository;

  ForgotPasswordVerifyUseCase({required this.authRepository});

  Future<String> call(ForgotPasswordVerifyBody request) {
    return authRepository.forgotPasswordVerify(request);
  }
}
