import 'package:carbooking/data/data-source/goong_ds.dart';
import 'package:carbooking/domain/entities/geo/goong_place_entity.dart';
import 'package:carbooking/domain/repositories/goong_repository.dart';

class GoongRepositoryImpl implements GoongRepository {
  final GoongDs _goongDs;

  GoongRepositoryImpl(this._goongDs);

  @override
  Future<List<GoongPlaceEntity>> fetchAutocomplete(
    String input, {
    String? location,
    int limit = 10,
    bool moreCompound = true,
  }) async {
    try {
      final response = await _goongDs.fetchAutocomplete(
        input,
        location: location,
        limit: limit,
        moreCompound: moreCompound,
      );

      final predictions = response.predictions ?? [];
      return predictions.map((p) {
        return GoongPlaceEntity(
          placeId: p.placeId ?? '',
          description: p.description ?? '',
          mainText: p.structuredFormatting?.mainText ?? '',
          secondaryText: p.structuredFormatting?.secondaryText ?? '',
          district: p.compound?.district,
          commune: p.compound?.commune,
          province: p.compound?.province,
        );
      }).toList();
    } catch (e) {
      throw Exception("Failed to fetch autocomplete: $e");
    }
  }

  @override
  Future<GoongPlaceEntity> fetchPlaceDetail(String placeId) async {
    try {
      final response = await _goongDs.fetchPlaceDetail(placeId);
      final result = response.result;

      if (result == null) {
        throw StateError('Goong Place Detail returned null');
      }

      return GoongPlaceEntity(
        placeId: result.placeId ?? placeId,
        description: result.formattedAddress ?? '',
        mainText: result.name ?? '',
        secondaryText: result.formattedAddress ?? '',
        lat: result.geometry?.location?.lat,
        lng: result.geometry?.location?.lng,
      );
    } catch (e) {
      throw Exception("Failed to fetch place detail: $e");
    }
  }

  @override
  Future<GoongGeocodeEntity> fetchReverseGeocode(double lat, double lng) async {
    try {
      final response = await _goongDs.fetchReverseGeocode(lat, lng);
      final results = response.results ?? [];

      if (results.isEmpty) {
        throw StateError('Goong Reverse Geocode returned empty');
      }

      final first = results.first;
      final components = first.addressComponents
              ?.map((c) => c.longName ?? '')
              .where((s) => s.isNotEmpty)
              .toList() ??
          [];

      return GoongGeocodeEntity(
        formattedAddress: first.formattedAddress ?? '',
        lat: first.geometry?.location?.lat ?? lat,
        lng: first.geometry?.location?.lng ?? lng,
        placeId: first.placeId,
        addressComponents: components,
      );
    } catch (e) {
      throw Exception("Failed to fetch reverse geocode: $e");
    }
  }
}
