// file: update_trip_status_entity.dart
import 'package:carbooking/domain/entities/user/user_data_entity.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/payment_method.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_trip_status_entity.freezed.dart';

@freezed
class UpdateTripStatusEntity with _$UpdateTripStatusEntity {
  const factory UpdateTripStatusEntity({
    required String id,
    required String code,
    required TripStatus status,
    required int point,
    required PaymentMethod method,
    required TripType type,
    required VehicleType vehicleType,
    required DateTime dateStart,
    required String phoneCustomer,
    required String pickupLocationId,
    required String dropoffLocationId,
    required String userPartner,
    required UserDataEntity userPartnerData,
    required bool isReminded,
    required bool isPopup,
    required bool isPopupAdmin,
    required bool isAdminSetPickup,
    required bool isPopupDriver,
    required bool isAdminWaiting,
    required DateTime createdAt,
    required bool isBroadcastedToAllDrivers,
    required DateTime updatedAt,
    required int v,
  }) = _UpdateTripStatusEntity;
}
