import 'package:carbooking/domain/entities/trip/trip_assignment_entity.dart';
import 'package:carbooking/domain/entities/trip/pickup_dropoff_location_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_user_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_id_history_entity.freezed.dart';

@freezed
class TripIdHistoryEntity with _$TripIdHistoryEntity {
  const factory TripIdHistoryEntity({
    required String id,
    required String code,
    required String status,
    required double point,
    required String method,
    required String type,
    required String typePrice,
    required double customerPrice,
    required double rosePrice,
    required String vehicleType,
    required int duration,
    required DateTime dateStart,
    required DateTime timePickup,
    required DateTime dateEnd,
    required String phoneCustomer,
    required PickupDropoffLocationEntity pickupLocationId,
    required PickupDropoffLocationEntity dropoffLocationId,
    required String userPartner,
    required String userDriver,
    required WalletUserEntity userPartnerData,
    required WalletUserEntity userDriverData,
    DateTime? timeWarning,
    @Default(false) bool isReminded,
    @Default(false) bool isWarning,
    @Default(false) bool isPopup,
    @Default(false) bool isWarningPopup,
    @Default(false) bool isPopupAdmin,
    @Default(false) bool isAdminSetPickup,
    @Default(false) bool isPopupDriver,
    @Default(false) bool isAdminWaiting,
    @Default(false) bool isBroadcastedToAllDrivers,
    required String chatId,
    DateTime? createdAt,
    DateTime? updatedAt,
    required List<TripAssignmentEntity> listTripAssignment,
  }) = _TripIdHistoryEntity;

  factory TripIdHistoryEntity.empty() => TripIdHistoryEntity(
        id: '',
        code: '',
        status: '',
        point: 0,
        method: '',
        type: '',
        typePrice: '',
        customerPrice: 0,
        rosePrice: 0,
        vehicleType: '',
        duration: 0,
        dateStart: DateTime.now(),
        timePickup: DateTime.now(),
        dateEnd: DateTime.now(),
        phoneCustomer: '',
        pickupLocationId: PickupDropoffLocationEntity.empty(),
        dropoffLocationId: PickupDropoffLocationEntity.empty(),
        userPartner: '',
        userDriver: '',
        userPartnerData: WalletUserEntity.empty(),
        userDriverData: WalletUserEntity.empty(),
        chatId: '',
        listTripAssignment: const [],
      );
}
