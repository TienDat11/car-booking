import 'package:carbooking/data/model/map4d/map4d_location_model.dart';
import 'package:carbooking/data/model/map4d/place_result_model.dart';
import 'package:map4d_services/map4d_services.dart';

abstract class Map4dPlacesRepository {
  Future<List<PlaceResult>> fetchSuggestion(String text,
      {Map4dLocationModel? location, bool acronym = false});
  Future<PlaceResult> fetchGeoCode(Map4dLocationModel? location);
  Future<List<PlaceResult>> nearbySearch(
      Map4dLocationModel? location, double radius);
}
