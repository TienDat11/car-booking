import 'package:carbooking/data/model/booking-acitvity-history/trip_assignment_model.dart';
import 'package:carbooking/data/model/booking-acitvity-history/pickup_dropoff_location_id_model.dart';
import 'package:carbooking/data/model/booking-acitvity-history/user_driver_partner_model.dart';
import 'package:carbooking/domain/entities/trip/trip_assignment_entity.dart';
import 'package:carbooking/domain/entities/trip/pickup_dropoff_location_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_id_history_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_user_entity.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:carbooking/data/model/base/base_model.dart';

part 'trip_id_history_model.g.dart';

@JsonSerializable()
class TripIdHistoryModel implements BaseModel<TripIdHistoryEntity> {
  @JsonKey(name: '_id', defaultValue: '')
  final String? id;
  @JsonKey(defaultValue: '')
  final String? code;
  @JsonKey(defaultValue: '')
  final String? status;
  @JsonKey(defaultValue: 0)
  final double? point;
  @JsonKey(defaultValue: '')
  final String? method;
  @JsonKey(defaultValue: '')
  final String? type;
  @JsonKey(defaultValue: '')
  final String? typePrice;
  @JsonKey(name: 'customer_price', defaultValue: 0)
  final double? customerPrice;
  @JsonKey(name: 'rose_price', defaultValue: 0)
  final double? rosePrice;
  @JsonKey(defaultValue: '')
  final String? vehicleType;
  @JsonKey(defaultValue: 0)
  final int? duration;
  final DateTime? dateStart;
  @JsonKey(name: 'timePickUp')
  final DateTime? timePickup;
  final DateTime? dateEnd;
  final String? phoneCustomer;
  final PickupDropoffLocationIdModel? pickupLocationId;
  final PickupDropoffLocationIdModel? dropoffLocationId;
  final String? userPartner;
  final DateTime? timeWarning;
  @JsonKey(defaultValue: false)
  final bool? isReminded;
  @JsonKey(defaultValue: '')
  final String? isWarning;
  @JsonKey(defaultValue: false)
  final bool? isPopup;
  @JsonKey(defaultValue: false)
  final bool? isWarningPopup;
  @JsonKey(defaultValue: false)
  final bool? isPopupAdmin;
  @JsonKey(defaultValue: false)
  final bool? isAdminSetPickup;
  @JsonKey(defaultValue: false)
  final bool? isPopupDriver;
  @JsonKey(defaultValue: false)
  final bool? isAdminWaiting;
  @JsonKey(defaultValue: false)
  final bool? isBroadcastedToAllDrivers;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? chatId;
  final UserDriverParnerModel? userPartnerData;
  final String? userDriver;
  final UserDriverParnerModel? userDriverData;
  @JsonKey(defaultValue: [])
  final List<TripAssignmentModel>? listTripAssignment;

  TripIdHistoryModel({
    this.id,
    this.code,
    this.status,
    this.point,
    this.method,
    this.type,
    this.typePrice,
    this.customerPrice,
    this.rosePrice,
    this.vehicleType,
    this.duration,
    this.dateStart,
    this.timePickup,
    this.dateEnd,
    this.phoneCustomer,
    this.pickupLocationId,
    this.dropoffLocationId,
    this.userPartner,
    this.timeWarning,
    this.isReminded,
    this.isWarning,
    this.isPopup,
    this.isWarningPopup,
    this.isPopupAdmin,
    this.isAdminSetPickup,
    this.isPopupDriver,
    this.isAdminWaiting,
    this.isBroadcastedToAllDrivers,
    this.createdAt,
    this.updatedAt,
    this.userPartnerData,
    this.userDriver,
    this.userDriverData,
    this.chatId,
    this.listTripAssignment,
  });

  factory TripIdHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$TripIdHistoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$TripIdHistoryModelToJson(this);

  @override
  TripIdHistoryEntity toEntity() {
    return TripIdHistoryEntity(
      id: id ?? '',
      code: code ?? '',
      status: status ?? '',
      type: type ?? '',
      duration: duration ?? 0,
      dateStart: dateStart ?? DateTime.now(),
      timePickup: timePickup ?? DateTime.now(),
      dateEnd: dateEnd ?? DateTime.now(),
      pickupLocationId: pickupLocationId?.toEntity() ??
          PickupDropoffLocationEntity(id: '', address: '', name: '', province: ''),
      dropoffLocationId: dropoffLocationId?.toEntity() ??
          PickupDropoffLocationEntity(id: '', address: '', name: '', province: ''),
      userPartner: userPartner ?? '',
      userPartnerData: userPartnerData?.toEntity() ?? WalletUserEntity.empty(),
      point: point ?? 0,
      method: method ?? '',
      typePrice: typePrice ?? '',
      customerPrice: customerPrice ?? 0,
      rosePrice: rosePrice ?? 0,
      vehicleType: vehicleType ?? '',
      phoneCustomer: phoneCustomer ?? '',
      userDriver: userDriver ?? '',
      userDriverData: userDriverData?.toEntity() ?? WalletUserEntity.empty(),
      chatId: chatId ?? '',
      listTripAssignment:
          listTripAssignment?.map((e) => e.toEntity()).toList() ?? [],
    );
  }
}
