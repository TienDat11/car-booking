import 'package:carbooking/domain/repositories/firebase_repository.dart';

class GetDeviceTokenUsecase {
  final FirebaseRepository firebaseRepository;

  GetDeviceTokenUsecase({required this.firebaseRepository});

  Future<String?> call() async {
    return await firebaseRepository.getDeviceToken();
  }
}
