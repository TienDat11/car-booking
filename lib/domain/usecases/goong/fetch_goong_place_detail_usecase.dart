import 'package:carbooking/domain/entities/geo/goong_place_entity.dart';
import 'package:carbooking/domain/repositories/goong_repository.dart';

class FetchGoongPlaceDetailUsecase {
  final GoongRepository _goongRepository;

  FetchGoongPlaceDetailUsecase(this._goongRepository);

  Future<GoongPlaceEntity> call(String placeId) async {
    if (placeId.isEmpty) {
      throw ArgumentError('placeId không được rỗng');
    }

    try {
      final result = await _goongRepository.fetchPlaceDetail(placeId);

      if (result.lat == null || result.lng == null) {
        throw StateError('Place Detail không trả về lat/lng');
      }

      return result;
    } catch (e) {
      throw Exception("Failed to fetch Goong place detail: $e");
    }
  }
}
