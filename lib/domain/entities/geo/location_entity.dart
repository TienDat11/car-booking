import 'package:carbooking/domain/entities/geo/lat_lng_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_entity.freezed.dart';

@freezed
class LocationEntity with _$LocationEntity {
  const factory LocationEntity({
    required String address,
    required LatLngEntity latLngEntity,
    required String name,
    required String houseNumber,
    required String extra,
    required String district,
    required String ward,
    required String province,
    required String street,
  }) = _LocationEntity;

  /// ✅ Factory tạo location mặc định khi dữ liệu null
  factory LocationEntity.empty() => LocationEntity(
        address: '',
        latLngEntity: const LatLngEntity(lat: 0, lng: 0),
        name: '',
        houseNumber: '',
        extra: '',
        district: '',
        ward: '',
        province: '',
        street: '',
      );
}
