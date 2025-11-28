import 'package:carbooking/data/data-source/map4d_places_ds.dart';
import 'package:carbooking/data/model/map4d/map4d_location_model.dart';
import 'package:carbooking/data/model/map4d/place_result_model.dart';
import 'package:carbooking/domain/repositories/map4d_places_repository.dart';

class Map4dPlacesRepositoryImpl implements Map4dPlacesRepository {
  final Map4dDs _map4dDs;

  Map4dPlacesRepositoryImpl(this._map4dDs);

  @override
  Future<List<PlaceResult>> fetchSuggestion(
    String text, {
    Map4dLocationModel? location,
    bool acronym = false,
  }) async {
    try {
      final data = await _map4dDs.fetchSuggestion(
        text,
        location: location,
        acronym: acronym,
      );
      return data.result ?? <PlaceResult>[];
    } catch (e) {
      // để nguyên Exception vì đây là dịch vụ bên thứ ba; UI sẽ gom về UnexpectedError
      throw Exception("Failed to fetch suggestions: $e");
    }
  }

  @override
  Future<PlaceResult> fetchGeoCode(Map4dLocationModel? location) async {
    if (location?.lat == null || location?.lng == null) {
      throw ArgumentError('location.lat và location.lng là bắt buộc');
    }
    try {
      final data = await _map4dDs.fetchGeoCode(location);
      final results = data.result ?? const <PlaceResult>[];
      if (results.isEmpty) {
        throw StateError('Map4D trả về danh sách rỗng');
      }
      return results.first;
    } catch (e) {
      throw Exception("Failed to fetch geocode: $e");
    }
  }

  @override
  Future<List<PlaceResult>> nearbySearch(
      Map4dLocationModel? location, double radius) async {
    try {
      final data = await _map4dDs.nearbySearch(location, radius);
      return data.result ?? <PlaceResult>[];
    } catch (e) {
      // để nguyên Exception vì đây là dịch vụ bên thứ ba; UI sẽ gom về UnexpectedError
      throw Exception("Failed to fetch suggestions: $e");
    }
  }
}
