import 'package:json_annotation/json_annotation.dart';
part 'socket_deposit_trip_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SocketDepositTripModel {
  final String? id;
  final String? code;
  final String? status;
  final double? point;
  final String? method;
  final String? type;
  final String? typePrice;
  @JsonKey(name: "customer_price")
  final int? customerPrice;
  @JsonKey(name: "rose_percent")
  final int? rosePercent;
  @JsonKey(name: "rose_price")
  final int? rosePrice;
  final String? vehicleType;
  final int? duration;
  final DateTime? dateStart;
  final DateTime? timePickUp;
  final DateTime? dateEnd;
  final String? phoneCustomer;
  final LocationModel? pickupLocationId;
  final LocationModel? dropoffLocationId;
  final String? userPartner;
  final DateTime? timeWarning;
  final UserPartnerDataModel? userPartnerData;

  // ✅ FIX: Thêm 3 fields thiếu
  final String? userDriver;
  final UserPartnerDataModel? userDriverData;
  final String? chatId;

  final bool? isReminded;
  // ✅ FIX: String → bool
  final String? isWarning;
  final bool? isPopup;
  final bool? isWarningPopup;
  final bool? isPopupAdmin;
  final bool? isAdminSetPickup;
  final bool? isPopupDriver;
  final bool? isAdminWaiting;
  final bool? isBroadcastedToAllDrivers;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  SocketDepositTripModel({
    this.id,
    this.code,
    this.status,
    this.point,
    this.method,
    this.type,
    this.typePrice,
    this.customerPrice,
    this.rosePercent,
    this.rosePrice,
    this.vehicleType,
    this.duration,
    this.dateStart,
    this.timePickUp,
    this.dateEnd,
    this.phoneCustomer,
    this.pickupLocationId,
    this.dropoffLocationId,
    this.userPartner,
    this.timeWarning,
    this.userPartnerData,
    // ✅ Thêm 3 fields
    this.userDriver,
    this.userDriverData,
    this.chatId,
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
  });

  factory SocketDepositTripModel.fromJson(Map<String, dynamic> json) =>
      _$SocketDepositTripModelFromJson(json);

  Map<String, dynamic> toJson() => _$SocketDepositTripModelToJson(this);
}

// Các model khác giữ nguyên...
@JsonSerializable()
class LocationModel {
  final String? id;
  final String? address;
  final CoordinateModel? coordinates;
  final String? name;
  @JsonKey(name: "house_number")
  final String? houseNumber;
  final String? extra;
  final String? district;
  final String? ward;
  final String? province;
  final String? street;

  LocationModel({
    this.id,
    this.address,
    this.coordinates,
    this.name,
    this.houseNumber,
    this.extra,
    this.district,
    this.ward,
    this.province,
    this.street,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);
}

@JsonSerializable()
class CoordinateModel {
  final double? lat;
  final double? lon;

  CoordinateModel({this.lat, this.lon});

  factory CoordinateModel.fromJson(Map<String, dynamic> json) =>
      _$CoordinateModelFromJson(json);

  Map<String, dynamic> toJson() => _$CoordinateModelToJson(this);
}

@JsonSerializable()
class UserPartnerDataModel {
  final String? userId;
  final String? fullName;
  final String? phone;
  final String? licensePlate;
  final String? vehicleBrand;
  final String? vehicleType;

  UserPartnerDataModel({
    this.userId,
    this.fullName,
    this.phone,
    this.licensePlate,
    this.vehicleBrand,
    this.vehicleType,
  });

  factory UserPartnerDataModel.fromJson(Map<String, dynamic> json) =>
      _$UserPartnerDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserPartnerDataModelToJson(this);
}
