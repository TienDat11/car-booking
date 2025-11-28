import 'package:carbooking/data/request/update_account_profile_body.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/repositories/user_repository.dart';

class UpdateIsOnlineUserUsecase {
  final UserRepository userRepository;

  UpdateIsOnlineUserUsecase(this.userRepository);
  Future<bool> call(bool isOnline, String userId) {
    return userRepository.updateUserOnline(isOnline, userId);
  }
}
