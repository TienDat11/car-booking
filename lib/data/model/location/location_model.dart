import 'package:carbooking/data/model/location/coordinates_model.dart';
import 'package:carbooking/domain/entities/geo/lat_lng_entity.dart';
import 'package:carbooking/domain/entities/geo/location_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class LocationModel {
  @JsonKey(name: 'coordinates')
  final CoordinatesModel? coordinatesModel;

  @JsonKey(name: 'display_name')
  final String? displayName;

  @JsonKey(name: 'name')
  final String? name;

  @JsonKey(name: 'house_number')
  final String? houseNumber;

  @JsonKey(name: 'extra')
  final String? extra;

  @JsonKey(name: 'district')
  final String? district;

  @JsonKey(name: 'ward')
  final String? ward;

  @JsonKey(name: 'province')
  final String? province;

  @JsonKey(name: 'street')
  final String? street;

  const LocationModel({
    this.coordinatesModel,
    this.displayName,
    this.name,
    this.houseNumber,
    this.extra,
    this.district,
    this.ward,
    this.province,
    this.street,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);

  /// Ghép address từ các phần không rỗng; ưu tiên displayName nếu có.
  String? _buildAddress() {
    String joinNonEmpty(List<String?> parts, String sep) => parts
        .where((s) => (s?.trim().isNotEmpty ?? false))
        .map((s) => s!.trim())
        .join(sep);

    final streetLine = joinNonEmpty([houseNumber, street], ' ');
    final built = joinNonEmpty([streetLine, ward, district, province], ', ');

    final dn = displayName?.trim();
    if (dn != null && dn.isNotEmpty) return dn;
    return built.isNotEmpty ? built : null;
  }

  LocationEntity toEntity() => LocationEntity(
        latLngEntity:
            coordinatesModel?.toEntity() ?? LatLngEntity(lat: 0.0, lng: 0.0),
        name: name ?? '',
        houseNumber: houseNumber ?? '',
        extra: extra ?? '',
        district: district ?? '',
        ward: ward ?? '',
        province: province ?? '',
        street: street ?? '',
        address: _buildAddress() ?? '',
      );
}
