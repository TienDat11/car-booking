import 'package:carbooking/data/data-source/location_ds.dart';
import 'package:carbooking/domain/entities/geo/goong_place_entity.dart';
import 'package:carbooking/domain/repositories/goong_repository.dart';

class FetchGoongAutocompleteUsecase {
  final GoongRepository _goongRepository;
  final LocationDs _locationDs;

  FetchGoongAutocompleteUsecase(this._goongRepository, this._locationDs);

  Future<List<GoongPlaceEntity>> call(
    String input, {
    int limit = 10,
    bool moreCompound = true,
  }) async {
    try {
      String? locationBias;

      final position = await _locationDs.getCurrentPosition();
      if (position != null) {
        locationBias = '${position.latitude},${position.longitude}';
      }

      final results = await _goongRepository.fetchAutocomplete(
        input,
        location: locationBias,
        limit: limit,
        moreCompound: moreCompound,
      );

      return results;
    } catch (e) {
      throw Exception("Failed to fetch Goong autocomplete: $e");
    }
  }
}
