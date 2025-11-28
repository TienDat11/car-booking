import 'package:carbooking/domain/repositories/user_repository.dart';

class DeleteAccountUsecase {
  final UserRepository userRepository;

  DeleteAccountUsecase({required this.userRepository});

  Future<void> call() async {
    await userRepository.deleteAccount();
  }
}
