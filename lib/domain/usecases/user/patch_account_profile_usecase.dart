import 'package:carbooking/data/request/update_account_profile_body.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/repositories/user_repository.dart';

class PatchAccountProfileUsecase {
  final UserRepository userRepository;

  PatchAccountProfileUsecase({required this.userRepository});
  Future<bool> call(UpdateAccountProfileBody body) {
    return userRepository.patchAccountProfile(body);
  }
}
