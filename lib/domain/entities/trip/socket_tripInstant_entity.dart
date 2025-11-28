import 'package:carbooking/domain/enums/accept_trip_popup_type.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'socket_tripInstant_entity.freezed.dart';

@freezed
class SocketTripInstantEntity with _$SocketTripInstantEntity {
  const factory SocketTripInstantEntity({
    required String tripId,
    required String pickupName,
    required String pickupLocation,
    required String phoneCustomer,
    required VehicleType vehicleType,
    required int point,
    required AcceptTripPopupType type,
  }) = _SocketTripInstantEntity;
}
