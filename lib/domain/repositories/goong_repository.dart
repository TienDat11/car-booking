import 'package:carbooking/domain/entities/geo/goong_place_entity.dart';

abstract class GoongRepository {
  Future<List<GoongPlaceEntity>> fetchAutocomplete(
    String input, {
    String? location,
    int limit,
    bool moreCompound,
  });

  Future<GoongPlaceEntity> fetchPlaceDetail(String placeId);

  Future<GoongGeocodeEntity> fetchReverseGeocode(double lat, double lng);
}
