import 'package:carbooking/domain/entities/geo/lat_lng_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'coordinates_model.g.dart';

@JsonSerializable(includeIfNull: false)
class CoordinatesModel {
  @JsonKey(name: 'lat')
  final double? lat;

  // JSON dùng "lon" → map vào biến lng cho thống nhất
  @JsonKey(name: 'lon')
  final double? lng;

  const CoordinatesModel({
    this.lat,
    this.lng,
  });

  factory CoordinatesModel.fromJson(Map<String, dynamic> json) =>
      _$CoordinatesModelFromJson(json);

  Map<String, dynamic> toJson() => _$CoordinatesModelToJson(this);

  /// Trả null nếu thiếu lat/lon
  LatLngEntity toEntity() {
    if (lat == null || lng == null) return LatLngEntity(lat: 0.0, lng: 0.0);

    return LatLngEntity(lat: lat!, lng: lng!);
  }

  bool get isValid => lat != null && lng != null;
}
