import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/data/model/booking-acitvity-history/trip_assignment_model.dart';
import 'package:carbooking/data/model/booking/user_partner_model.dart';
import 'package:carbooking/data/model/location/coordinates_model.dart';
import 'package:carbooking/data/model/wallet/wallet_history_detail_model.dart';
import 'package:carbooking/domain/entities/trip/trip_assignment_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';
import 'package:carbooking/domain/entities/user/user_data_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'trip_detail_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TripDetailModel implements BaseModel<TripDetailEntity> {
  @JsonKey(name: "_id")
  final String id;

  @JsonKey(name: "code")
  final String code;

  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "point")
  final double? point;

  @JsonKey(name: "method")
  final String method;

  @JsonKey(name: "type")
  final String type; // instant | tour | airport

  @JsonKey(name: "typePrice")
  final String? typePrice; // (chỉ có ở airport, tour)

  @JsonKey(name: "customer_price")
  final double? customerPrice; // (airport, tour)

  @JsonKey(name: "rose_percent")
  final double? rosePercent; // (airport, tour)

  @JsonKey(name: "rose_price")
  final double? rosePrice; // (airport, tour)

  @JsonKey(name: "vehicleType")
  final String vehicleType;

  @JsonKey(name: "duration")
  final int? duration; // (chỉ có ở tour)

  @JsonKey(name: "dateStart")
  final DateTime dateStart;

  @JsonKey(name: "timePickUp")
  final DateTime? timePickUp; // (airport, tour)

  @JsonKey(name: "dateEnd")
  final DateTime? dateEnd; // (chỉ có ở tour)

  @JsonKey(name: "phoneCustomer")
  final String phoneCustomer;

  @JsonKey(name: "pickupLocationId")
  final String pickupLocationId;

  @JsonKey(name: "dropoffLocationId")
  final String dropoffLocationId;

  @JsonKey(name: "userPartner")
  final String userPartner;

  @JsonKey(name: "timeWarning")
  final DateTime timeWarning;

  @JsonKey(name: "userPartnerData")
  final UserDataModel? userPartnerData;

  // Flags
  @JsonKey(name: "isReminded")
  final bool? isReminded;

  @JsonKey(name: "isWarning")
  final String? isWarning; // lưu ý: có chỗ là "false" (string) không phải bool

  @JsonKey(name: "isPopup")
  final bool? isPopup;

  @JsonKey(name: "isWarningPopup")
  final bool? isWarningPopup;

  @JsonKey(name: "isPopupAdmin")
  final bool? isPopupAdmin;

  @JsonKey(name: "isAdminSetPickup")
  final bool? isAdminSetPickup;

  @JsonKey(name: "isPopupDriver")
  final bool? isPopupDriver;

  @JsonKey(name: "isAdminWaiting")
  final bool? isAdminWaiting;

  @JsonKey(name: "isBroadcastedToAllDrivers")
  final bool? isBroadcastedToAllDrivers;

  @JsonKey(name: "createdAt")
  final DateTime createdAt;

  @JsonKey(name: "updatedAt")
  final DateTime updatedAt;

  @JsonKey(name: "userDriver")
  final String? userDriver; // (airport mới có)

  @JsonKey(name: "userDriverData")
  final UserDataModel? userDriverData; // (airport mới có)

  @JsonKey(name: "reason")
  final String? reason;

  @JsonKey(name: "statusCancel")
  final String? statusCancel;

  @JsonKey(name: "pickupLocation")
  final Location pickupLocation;

  @JsonKey(name: "dropoffLocation")
  final Location dropoffLocation;

  @JsonKey(name: "chatId")
  final String? chatId;

  @JsonKey(name: "listTripAssignment")
  final List<TripAssignmentModel>? listTripAssignment;

  TripDetailModel({
    required this.id,
    required this.code,
    required this.status,
    this.point,
    required this.method,
    required this.type,
    this.typePrice,
    this.customerPrice,
    this.rosePercent,
    this.rosePrice,
    required this.vehicleType,
    this.duration,
    required this.dateStart,
    this.timePickUp,
    this.dateEnd,
    required this.phoneCustomer,
    required this.pickupLocationId,
    required this.dropoffLocationId,
    required this.userPartner,
    required this.timeWarning,
    this.userPartnerData,
    this.isReminded,
    this.isWarning,
    this.isPopup,
    this.isWarningPopup,
    this.isPopupAdmin,
    this.isAdminSetPickup,
    this.isPopupDriver,
    this.isAdminWaiting,
    this.isBroadcastedToAllDrivers,
    required this.createdAt,
    required this.updatedAt,
    this.userDriver,
    this.userDriverData,
    this.reason,
    this.statusCancel,
    required this.pickupLocation,
    required this.dropoffLocation,
    this.chatId,
    this.listTripAssignment,
  });

  factory TripDetailModel.fromJson(Map<String, dynamic> json) =>
      _$TripDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$TripDetailModelToJson(this);

  @override
  TripDetailEntity toEntity() {
    return TripDetailEntity(
      id: id,
      code: code,
      status: status,
      point: point ?? 0,
      method: method,
      type: type,
      typePrice: typePrice ?? '',
      customerPrice: customerPrice ?? 0,
      rosePercent: rosePercent ?? 0,
      rosePrice: rosePrice ?? 0,
      vehicleType: vehicleType,
      duration: duration ?? 0,
      dateStart: dateStart,
      timePickUp: timePickUp ?? DateTime.now(),
      dateEnd: dateEnd ?? DateTime.now(),
      phoneCustomer: phoneCustomer,
      pickupLocationId: pickupLocationId,
      dropoffLocationId: dropoffLocationId,
      userPartner: userPartner,
      timeWarning: timeWarning,
      userPartnerData: userPartnerData?.toEntity() ?? UserDataEntity.empty(),
      isReminded: isReminded ?? false,
      isWarning: isWarning ?? '',
      isPopup: isPopup ?? false,
      isWarningPopup: isWarningPopup ?? false,
      isPopupAdmin: isPopupAdmin ?? false,
      isAdminSetPickup: isAdminSetPickup ?? false,
      isPopupDriver: isPopupDriver ?? false,
      isAdminWaiting: isAdminWaiting ?? false,
      isBroadcastedToAllDrivers: isBroadcastedToAllDrivers ?? false,
      createdAt: createdAt,
      updatedAt: updatedAt,
      userDriver: userDriver ?? '',
      userDriverData: userDriverData?.toEntity() ?? UserDataEntity(),
      reason: reason ?? '',
      statusCancel: statusCancel ?? '',
      pickupLocation: pickupLocation,
      dropoffLocation: dropoffLocation,
      chatId: chatId,
      listTripAssignment:
          listTripAssignment?.map((e) => e.toEntity()).toList() ?? [],
    );
  }
}

@JsonSerializable()
class Location {
  @JsonKey(name: "_id")
  final String? id;
  @JsonKey(name: "coordinates")
  final CoordinatesModel? coordinates;
  @JsonKey(name: "address")
  final String? address;

  @JsonKey(name: "name")
  final String? name;

  @JsonKey(name: "house_number")
  final String? houseNumber;

  @JsonKey(name: "extra")
  final String? extra;

  @JsonKey(name: "district")
  final String? district;

  @JsonKey(name: "ward")
  final String? ward;

  @JsonKey(name: "province")
  final String? province;

  Location({
    this.id,
    this.coordinates,
    this.address,
    this.name,
    this.houseNumber,
    this.extra,
    this.district,
    this.ward,
    this.province,
  });

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}
