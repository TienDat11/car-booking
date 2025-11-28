import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/repositories/user_repository.dart';

class GetAccountProfileUsecase {
  final UserRepository userRepository;

  GetAccountProfileUsecase({required this.userRepository});
  Future<UserEntity> call() {
    return userRepository.getAccountProfile();
  }
}


