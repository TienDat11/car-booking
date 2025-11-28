import 'package:carbooking/data/data-source/location_ds.dart';
import 'package:carbooking/data/model/map4d/map4d_location_model.dart';
import 'package:carbooking/data/model/map4d/place_result_model.dart';
import 'package:carbooking/domain/repositories/map4d_places_repository.dart';

class FetchGeoCodeUsecase {
  final Map4dPlacesRepository repo;
  final LocationDs _locationDs;

  FetchGeoCodeUsecase(this.repo, this._locationDs);

  Future<PlaceResult> call() async {
    final position = await _locationDs.getCurrentPosition();
    if (position == null) {
      throw Exception("Could not fetch current location.");
    }
    return repo.fetchGeoCode(Map4dLocationModel(
      lat: position.latitude,
      lng: position.longitude,
    ));
  }
}
