import 'package:carbooking/domain/entities/geo/location_entity.dart';
import 'package:carbooking/domain/entities/trip/update_trip_status_entity.dart';
import 'package:carbooking/domain/entities/user/user_data_entity.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';

part 'socket_current_trip_entity.freezed.dart';

@freezed
class SocketCurrentTripEntity with _$SocketCurrentTripEntity {
  const factory SocketCurrentTripEntity({
    required String id,
    required String code,
    required TripStatus status,
    required int point,
    required String method,
    required TripType type,
    required VehicleType vehicleType,
    required DateTime dateStart,
    required String phoneCustomer,
    required LocationEntity pickupLocation,
    required LocationEntity dropoffLocation,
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
    UserDataEntity? userDriverData,
    // cũ
    String? isWarning,
    bool? isWarningPopup,
    DateTime? timeWarning,
    String? reason,
    UserDataEntity? cancelBy,
    String? statusCancel,
    int? v,
    // mới
    String? typePrice,
    double? customerPrice,
    double? rosePercent,
    double? rosePrice,
    String? typeTour,
    int? duration,
    DateTime? dateEnd,
    DateTime? timePickUp,
    String? chatId,
    List<dynamic>? listTripAssignment,
  }) = _SocketCurrentTripEntity;
}
