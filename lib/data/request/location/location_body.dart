import 'dart:math' as math;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:carbooking/data/request/location/coordinates_body.dart';

part 'location_body.g.dart';

@JsonSerializable(explicitToJson: true)
class LocationBody {
  @JsonKey(name: 'coordinates')
  final CoordinatesBody coordinatesBody;

  @JsonKey(name: 'display_name')
  final String displayName;

  @JsonKey(name: 'name')
  final String name;

  @JsonKey(name: 'house_number')
  final String houseNumber;

  @JsonKey(name: 'extra')
  final String extra;

  @JsonKey(name: 'district')
  final String district;

  @JsonKey(name: 'ward')
  final String ward;

  @JsonKey(name: 'province')
  final String province;

  @JsonKey(name: 'street')
  final String street;

  const LocationBody({
    required this.coordinatesBody,
    required this.displayName,
    required this.name,
    required this.houseNumber,
    required this.extra,
    required this.district,
    required this.ward,
    required this.province,
    required this.street,
  });

  factory LocationBody.fromJson(Map<String, dynamic> json) =>
      _$LocationBodyFromJson(json);

  Map<String, dynamic> toJson() => _$LocationBodyToJson(this);
  factory LocationBody.empty() => LocationBody(
        coordinatesBody: CoordinatesBody(lat: 0, lng: 0),
        displayName: '',
        name: '',
        houseNumber: '',
        extra: '',
        district: '',
        ward: '',
        province: '',
        street: '',
      );
  // ---------- Helpers ----------
  double get lat => coordinatesBody.lat;
  double get lon => coordinatesBody.lng;
  bool get hasCoordinates => !(lat == 0 && lon == 0);

  String _joinNonEmpty(List<String> parts, String sep) =>
      parts.map((e) => e.trim()).where((e) => e.isNotEmpty).join(sep);

  String get streetLine => _joinNonEmpty([houseNumber, street], ' ');
  String get areaLine => _joinNonEmpty([ward, district, province], ', ');

  String fullAddress({bool includeName = false}) {
    final built = _joinNonEmpty([streetLine, ward, district, province], ', ');
    if (includeName && name.trim().isNotEmpty) {
      return _joinNonEmpty([name, built], ' · ');
    }
    return displayName.trim().isNotEmpty ? displayName : built;
  }

  double _deg2rad(double d) => d * math.pi / 180.0;

  /// Haversine (m)
  double distanceMetersTo(LocationBody other) {
    const R = 6371000.0;
    final dLat = _deg2rad(other.lat - lat);
    final dLon = _deg2rad(other.lon - lon);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_deg2rad(lat)) *
            math.cos(_deg2rad(other.lat)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return R * c;
  }

  @override
  String toString() {
    final parts = <String>[
      if (displayName.trim().isNotEmpty) 'displayName: "$displayName"',
      if (name.trim().isNotEmpty) 'name: "$name"',
      if (houseNumber.trim().isNotEmpty) 'houseNumber: "$houseNumber"',
      if (street.trim().isNotEmpty) 'street: "$street"',
      if (ward.trim().isNotEmpty) 'ward: "$ward"',
      if (district.trim().isNotEmpty) 'district: "$district"',
      if (province.trim().isNotEmpty) 'province: "$province"',
      'lat: ${lat.toStringAsFixed(6)}',
      'lon: ${lon.toStringAsFixed(6)}',
    ];
    return 'LocationBody(${parts.join(', ')})';
  }
}
