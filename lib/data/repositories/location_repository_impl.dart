import 'package:carbooking/data/data-source/location_ds.dart';
import 'package:carbooking/domain/repositories/location_repository.dart';
import 'package:geolocator/geolocator.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationDs _locationDs;

  LocationRepositoryImpl(this._locationDs);

  @override
  Future<Position?> getCurrentPosition() {
    try {
      final result = _locationDs.getCurrentPosition();
      return result;
    } catch (e) {
      rethrow;
    }
  }
}
