import 'package:carbooking/domain/repositories/location_repository.dart';
import 'package:geolocator/geolocator.dart';

class GetCurrentPositionUsecase {
  final LocationRepository _locationRepository;

  GetCurrentPositionUsecase(this._locationRepository);

  Future<Position?> call() {
    final result = _locationRepository.getCurrentPosition();
    return result;
  }
}
