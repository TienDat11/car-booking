// driver_info_entity.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'driver_info_entity.freezed.dart';

@freezed
class DriverInfoEntity with _$DriverInfoEntity {
  const factory DriverInfoEntity({
    required String name,
    required String plateNumber,
    required String vehicleModel,
    String? avatarUrl,
  }) = _DriverInfoEntity;
}
