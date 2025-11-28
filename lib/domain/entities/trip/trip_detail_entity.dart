import 'package:carbooking/data/model/booking/user_partner_model.dart';
import 'package:carbooking/data/model/trip/trip_detail_model.dart';
import 'package:carbooking/domain/entities/user/user_data_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:carbooking/domain/entities/trip/pickup_dropoff_location_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_assignment_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_user_entity.dart';

part 'trip_detail_entity.freezed.dart';

@freezed
class TripDetailEntity with _$TripDetailEntity {
  const factory TripDetailEntity({
    required String id,
    required String code,
    required String status,
    required double point,
    required String method,
    required String type, // instant | tour | airport
    required String typePrice, // (airport, tour)
    required double customerPrice, // (airport, tour)
    required double rosePercent, // (airport, tour)
    required double rosePrice, // (airport, tour)
    required String vehicleType,
    required int duration, // (tour)
    required DateTime dateStart,
    required DateTime timePickUp, // (airport, tour)
    required DateTime dateEnd, // (tour)
    required String phoneCustomer,
    required String pickupLocationId,
    required String dropoffLocationId,
    required String userPartner,
    required DateTime timeWarning,
    required UserDataEntity userPartnerData,
    required bool isReminded,
    required String isWarning, // chuỗi "false" hoặc "true"
    required bool isPopup,
    required bool isWarningPopup,
    required bool isPopupAdmin,
    required bool isAdminSetPickup,
    required bool isPopupDriver,
    required bool isAdminWaiting,
    required bool isBroadcastedToAllDrivers,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String userDriver,
    required UserDataEntity userDriverData,
    required String reason,
    required String statusCancel,
    required Location pickupLocation,
    required Location dropoffLocation,
    String? chatId,
    required List<TripAssignmentEntity> listTripAssignment,
  }) = _TripDetailEntity;
}
