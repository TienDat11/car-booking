import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/data/request/auth/change_password_body.dart';
import 'package:carbooking/data/request/auth/forgot_password_request_body.dart';
import 'package:carbooking/domain/repositories/user_repository.dart';

class ChangePasswordUsecase {
  final UserRepository userRepository;

  ChangePasswordUsecase({required this.userRepository});

  Future<void> call(ChangePasswordBody body) async {
    await userRepository.changePassword(body);
  }
}
