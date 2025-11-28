import 'package:carbooking/data/model/booking/user_partner_model.dart';
import 'package:carbooking/data/model/location/location_model.dart';
import 'package:carbooking/domain/entities/geo/location_entity.dart';
import 'package:carbooking/domain/entities/user/user_data_entity.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';

part 'socket_current_trip_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SocketCurrentTripModel implements BaseModel<SocketCurrentTripEntity> {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'code')
  final String? code;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'point')
  final int? point;
  @JsonKey(name: 'method')
  final String? method;
  @JsonKey(name: 'type')
  final String? type;
  @JsonKey(name: 'vehicleType')
  final String? vehicleType;
  @JsonKey(name: 'dateStart')
  final DateTime? dateStart;
  @JsonKey(name: 'phoneCustomer')
  final String? phoneCustomer;
  @JsonKey(name: 'pickupLocationId')
  final LocationModel? pickupLocationId;
  @JsonKey(name: 'dropoffLocationId')
  final LocationModel? dropoffLocationId;
  @JsonKey(name: 'userPartnerData')
  final UserDataModel? userPartnerData;
  @JsonKey(name: 'userDriverData')
  final UserDataModel? userDriverData;
  @JsonKey(name: 'isReminded')
  final bool? isReminded;
  @JsonKey(name: 'isWarning')
  final String? isWarning;
  @JsonKey(name: 'isPopup')
  final bool? isPopup;
  @JsonKey(name: 'isWarningPopup')
  final bool? isWarningPopup;
  @JsonKey(name: 'isPopupAdmin')
  final bool? isPopupAdmin;
  @JsonKey(name: 'isAdminSetPickup')
  final bool? isAdminSetPickup;
  @JsonKey(name: 'isPopupDriver')
  final bool? isPopupDriver;
  @JsonKey(name: 'isAdminWaiting')
  final bool? isAdminWaiting;
  @JsonKey(name: 'isBroadcastedToAllDrivers')
  final bool? isBroadcastedToAllDrivers;
  @JsonKey(name: 'timeWarning')
  final DateTime? timeWarning;
  @JsonKey(name: 'createdAt')
  final DateTime? createdAt;
  @JsonKey(name: 'updatedAt')
  final DateTime? updatedAt;

  // ✅ Các trường mới từ payload
  @JsonKey(name: 'userPartner')
  final String? userPartner;
  @JsonKey(name: 'typePrice')
  final String? typePrice;
  @JsonKey(name: 'customer_price')
  final double? customerPrice;
  @JsonKey(name: 'rose_percent')
  final double? rosePercent;
  @JsonKey(name: 'rose_price')
  final double? rosePrice;
  @JsonKey(name: 'typeTour')
  final String? typeTour;
  @JsonKey(name: 'duration')
  final int? duration;
  @JsonKey(name: 'dateEnd')
  final DateTime? dateEnd;
  @JsonKey(name: 'timePickUp')
  final DateTime? timePickUp;
  @JsonKey(name: 'chatId')
  final String? chatId;
  @JsonKey(name: 'listTripAssignment')
  final List<dynamic>? listTripAssignment;

  // thêm các trường sẵn có khác
  @JsonKey(name: 'reason')
  final String? reason;
  @JsonKey(name: 'cancelBy')
  final UserDataModel? cancelBy;
  @JsonKey(name: 'statusCancel')
  final String? statusCancel;
  @JsonKey(name: '__v')
  final int? v;

  SocketCurrentTripModel({
    this.id,
    this.code,
    this.status,
    this.point,
    this.method,
    this.type,
    this.vehicleType,
    this.dateStart,
    this.phoneCustomer,
    this.pickupLocationId,
    this.dropoffLocationId,
    this.userPartnerData,
    this.userDriverData,
    this.isReminded,
    this.isWarning,
    this.isPopup,
    this.isWarningPopup,
    this.isPopupAdmin,
    this.isAdminSetPickup,
    this.isPopupDriver,
    this.isAdminWaiting,
    this.isBroadcastedToAllDrivers,
    this.timeWarning,
    this.createdAt,
    this.updatedAt,
    this.userPartner,
    this.typePrice,
    this.customerPrice,
    this.rosePercent,
    this.rosePrice,
    this.typeTour,
    this.duration,
    this.dateEnd,
    this.timePickUp,
    this.chatId,
    this.listTripAssignment,
    this.reason,
    this.cancelBy,
    this.statusCancel,
    this.v,
  });

  factory SocketCurrentTripModel.fromJson(Map<String, dynamic> json) =>
      _$SocketCurrentTripModelFromJson(json);

  Map<String, dynamic> toJson() => _$SocketCurrentTripModelToJson(this);

  @override
  SocketCurrentTripEntity toEntity() {
    return SocketCurrentTripEntity(
      id: id ?? '',
      code: code ?? '',
      status:
          status != null ? TripStatus.fromValue(status!) : TripStatus.canceled,
      point: point ?? 0,
      method: method ?? '',
      type: type != null ? TripType.fromValue(type!) : TripType.INSTANT,
      vehicleType: vehicleType != null
          ? VehicleType.fromValue(vehicleType!)
          : VehicleType.FOUR_SEAT,
      dateStart: dateStart ?? DateTime.fromMillisecondsSinceEpoch(0),
      phoneCustomer: phoneCustomer ?? '',
      pickupLocation:
          pickupLocationId?.toEntity() ?? LocationEntity.empty(), // phòng null
      dropoffLocation:
          dropoffLocationId?.toEntity() ?? LocationEntity.empty(), // phòng null
      userPartner: userPartner ?? '',
      userPartnerData: userPartnerData?.toEntity() ?? UserDataEntity(),
      isReminded: isReminded ?? false,
      isPopup: isPopup ?? false,
      isPopupAdmin: isPopupAdmin ?? false,
      isAdminSetPickup: isAdminSetPickup ?? false,
      isPopupDriver: isPopupDriver ?? false,
      isAdminWaiting: isAdminWaiting ?? false,
      createdAt: createdAt ?? DateTime.fromMillisecondsSinceEpoch(0),
      isBroadcastedToAllDrivers: isBroadcastedToAllDrivers ?? false,
      updatedAt: updatedAt ?? DateTime.fromMillisecondsSinceEpoch(0),
      userDriverData: userDriverData?.toEntity(),
      // mới thêm
      isWarning: isWarning,
      isWarningPopup: isWarningPopup,
      timeWarning: timeWarning,
      reason: reason,
      cancelBy: cancelBy?.toEntity(),
      statusCancel: statusCancel,
      v: v,
      // các field mới
      typePrice: typePrice,
      customerPrice: customerPrice,
      rosePercent: rosePercent,
      rosePrice: rosePrice,
      typeTour: typeTour,
      duration: duration,
      dateEnd: dateEnd,
      timePickUp: timePickUp,
      chatId: chatId,
      listTripAssignment: listTripAssignment,
    );
  }
}
