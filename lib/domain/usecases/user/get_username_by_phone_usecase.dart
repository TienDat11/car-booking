import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/repositories/user_repository.dart';

class GetUsernameByPhoneUsecase {
  final UserRepository userRepository;

  GetUsernameByPhoneUsecase({required this.userRepository});
  Future<String> call(String phone) {
    return userRepository.getUsernameByPhone(phone);
  }
}


