import 'package:carbooking/core/network/api_client.dart';
import 'package:carbooking/core/network/remote_config.dart';
import 'package:carbooking/data/model/map4d/map4d_location_model.dart';
import 'package:carbooking/data/model/map4d/map4d_places_response_model.dart';

class Map4dDs {
  final ApiClient _apiClient;

  Map4dDs(this._apiClient);

  Future<Map4dPlacesResponse> fetchSuggestion(
    String text, {
    Map4dLocationModel? location,
    bool acronym = false,
  }) async {
    try {
      final query = {
        'key': RemoteConfig.kMap4DAPIKey,
        'text': text,
        'location': _buildLocationQueryParam(location),
        'acronym': acronym.toString(),
      }..removeWhere((k, v) => v == null || (v.isEmpty));

      final response = await _apiClient.get(
        '${RemoteConfig.kMap4DBaseURL}/autosuggest',
        queryParameters: query,
      );
      return Map4dPlacesResponse.fromJson(
          response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception("Failed to fetch data from Map4D API: $e");
    }
  }

  Future<Map4dPlacesResponse> nearbySearch(
    Map4dLocationModel? location,
    double radius,
  ) async {
    try {
      final query = {
        'key': RemoteConfig.kMap4DAPIKey,
        'radius': 5000,
        'location': _buildLocationQueryParam(location),
        'types': 'point, cafe, restaurant',
      }..removeWhere((k, v) => v == null);

      final response = await _apiClient.get(
        '${RemoteConfig.kMap4DBaseURL}/place/nearby-search',
        queryParameters: query,
      );
      return Map4dPlacesResponse.fromJson(
          response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception("Failed to fetch data from Map4D API: $e");
    }
  }

  /// GIỮ NGUYÊN PATTERN: trả về wrapper Map4dPlacesResponse
  Future<Map4dPlacesResponse> fetchGeoCode(Map4dLocationModel? location) async {
    try {
      final query = {
        'key': RemoteConfig.kMap4DAPIKey,
        'location': _buildLocationQueryParam(location),
      }..removeWhere((k, v) => v == null || (v.isEmpty));

      final response = await _apiClient.get(
        '${RemoteConfig.kMap4DBaseURL}/v2/geocode',
        queryParameters: query,
      );
      return Map4dPlacesResponse.fromJson(
          response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception("Failed to fetch data from Map4D API: $e");
    }
  }

  String? _buildLocationQueryParam(Map4dLocationModel? location) {
    final lat = location?.lat, lng = location?.lng;
    if (lat == null || lng == null) return null;
    return '$lat,$lng'; // Đúng format API của bạn
  }
}
