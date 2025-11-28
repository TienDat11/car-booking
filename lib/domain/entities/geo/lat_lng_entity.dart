import 'package:freezed_annotation/freezed_annotation.dart';

part 'lat_lng_entity.freezed.dart';

@freezed
class LatLngEntity with _$LatLngEntity {
  const factory LatLngEntity({
    required double lat,
    required double lng,
  }) = _LatLngEntity;
}
