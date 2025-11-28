// Project imports:
  import 'package:carbooking/domain/enums/enum.dart';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'vehicle_entity.freezed.dart';

@freezed
class VehicleEntity with _$VehicleEntity {
  const factory VehicleEntity({
    required String licensePlate,
    required String brand,
    required String color,
    required VehicleType type,
  }) = _VehicleEntity;
}
