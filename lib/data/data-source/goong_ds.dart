import 'package:carbooking/core/network/api_client.dart';
import 'package:carbooking/core/network/remote_config.dart';
import 'package:carbooking/data/model/goong/goong_autocomplete_model.dart';
import 'package:carbooking/data/model/goong/goong_geocode_model.dart';
import 'package:carbooking/data/model/goong/goong_place_detail_model.dart';

class GoongDs {
  final ApiClient _apiClient;

  GoongDs(this._apiClient);

  Future<GoongAutocompleteResponse> fetchAutocomplete(
    String input, {
    String? location,
    int limit = 10,
    bool moreCompound = true,
  }) async {
    try {
      final query = {
        'api_key': RemoteConfig.kGoongAPIKey,
        'input': input,
        if (location != null) 'location': location,
        'limit': limit.toString(),
        'more_compound': moreCompound.toString(),
      };

      final response = await _apiClient.get(
        '${RemoteConfig.kGoongBaseURL}/Place/AutoComplete',
        queryParameters: query,
      );
      return GoongAutocompleteResponse.fromJson(
        response.data as Map<String, dynamic>,
      );
    } catch (e) {
      throw Exception("Failed to fetch autocomplete from Goong API: $e");
    }
  }

  Future<GoongPlaceDetailResponse> fetchPlaceDetail(String placeId) async {
    try {
      final query = {
        'api_key': RemoteConfig.kGoongAPIKey,
        'place_id': placeId,
      };

      final response = await _apiClient.get(
        '${RemoteConfig.kGoongBaseURL}/Place/Detail',
        queryParameters: query,
      );
      return GoongPlaceDetailResponse.fromJson(
        response.data as Map<String, dynamic>,
      );
    } catch (e) {
      throw Exception("Failed to fetch place detail from Goong API: $e");
    }
  }

  Future<GoongGeocodeResponse> fetchReverseGeocode(
    double lat,
    double lng,
  ) async {
    try {
      final query = {
        'api_key': RemoteConfig.kGoongAPIKey,
        'latlng': '$lat,$lng',
      };

      final response = await _apiClient.get(
        '${RemoteConfig.kGoongBaseURL}/Geocode',
        queryParameters: query,
      );
      return GoongGeocodeResponse.fromJson(
        response.data as Map<String, dynamic>,
      );
    } catch (e) {
      throw Exception("Failed to fetch reverse geocode from Goong API: $e");
    }
  }
}
