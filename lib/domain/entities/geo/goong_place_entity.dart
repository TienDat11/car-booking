import 'package:freezed_annotation/freezed_annotation.dart';

part 'goong_place_entity.freezed.dart';

@freezed
class GoongPlaceEntity with _$GoongPlaceEntity {
  const factory GoongPlaceEntity({
    required String placeId,
    required String description,
    required String mainText,
    required String secondaryText,
    String? district,
    String? commune,
    String? province,
    double? lat,
    double? lng,
  }) = _GoongPlaceEntity;

  factory GoongPlaceEntity.empty() => const GoongPlaceEntity(
        placeId: '',
        description: '',
        mainText: '',
        secondaryText: '',
      );
}

@freezed
class GoongGeocodeEntity with _$GoongGeocodeEntity {
  const factory GoongGeocodeEntity({
    required String formattedAddress,
    required double lat,
    required double lng,
    String? placeId,
    List<String>? addressComponents,
  }) = _GoongGeocodeEntity;

  factory GoongGeocodeEntity.empty() => const GoongGeocodeEntity(
        formattedAddress: '',
        lat: 0,
        lng: 0,
      );
}
