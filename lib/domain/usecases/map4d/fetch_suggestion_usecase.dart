import 'package:carbooking/core/utils/vn_address_parser.dart';
import 'package:carbooking/data/data-source/location_ds.dart';
import 'package:carbooking/data/model/map4d/map4d_location_model.dart';
import 'package:carbooking/data/model/map4d/place_result_model.dart';
import 'package:carbooking/domain/repositories/map4d_places_repository.dart';

class FetchSuggestionUsecase {
  final Map4dPlacesRepository _map4dPlacesRepository;
  final LocationDs _locationDs;

  FetchSuggestionUsecase(this._map4dPlacesRepository, this._locationDs);

  Future<List<PlaceResult>> call(String text, {bool acronym = false}) async {
    try {
      // 2) lấy vị trí hiện tại để bias autosuggest
      final position = await _locationDs.getCurrentPosition();
      if (position == null) {
        throw Exception("Could not fetch current location.");
      }
      // 3) gọi repo
      final results = await _map4dPlacesRepository.fetchSuggestion(
        text,
        location: Map4dLocationModel(
          lng: position.longitude,
          lat: position.latitude,
        ),
        acronym: acronym,
      );
      // // 4) LỌC: bỏ mọi kết quả có type chứa 'admin_level'
      final filtered = results.where(_notAdminLevel).toList(growable: false);
      for (var element in filtered) {
        final results = parseVietnameseAddress(element.address!);
        print('\n$results');
      }
      return filtered;
    } catch (e) {
      throw Exception("Failed to fetch suggestion: $e");
    }
  }

  // ---------- Helpers ----------
  bool _notAdminLevel(PlaceResult p) {
    final ts = p.types ?? const <String>[];
    for (final t in ts) {
      if (t.toLowerCase().contains('admin_level')) {
        return false; // loại bỏ
      }
    }
    return true; // giữ lại
  }
}
