import 'package:carbooking/domain/entities/geo/goong_place_entity.dart';
import 'package:carbooking/domain/repositories/goong_repository.dart';


class FetchGoongReverseGeocodeUsecase {
  final GoongRepository _goongRepository;

  FetchGoongReverseGeocodeUsecase(this._goongRepository);

  Future<GoongGeocodeEntity> call(double lat, double lng) async {
    if (lat == 0 && lng == 0) {
      throw ArgumentError('lat/lng không hợp lệ');
    }

    try {
      return await _goongRepository.fetchReverseGeocode(lat, lng);
    } catch (e) {
      throw Exception("Failed to fetch Goong reverse geocode: $e");
    }
  }
}
