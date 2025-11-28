import 'package:carbooking/domain/repositories/trip_socket_repository.dart';

class UpdateUserLocationUsecase {
  final TripSocketRepository repo;
  UpdateUserLocationUsecase(this.repo);

  Future<void> call(double lat, double lng, String province) {
    return repo.updateUserLocation(lat, lng, province);
  }
}
