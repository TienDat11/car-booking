import 'package:json_annotation/json_annotation.dart';

// Domain enums bạn đã có sẵn:
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:carbooking/domain/enums/payment_method.dart';
import 'package:carbooking/domain/enums/enum.dart'; // VehicleType

part 'trip_info_model.g.dart';

@JsonSerializable(explicitToJson: true)
class TripInfoModel {
  @JsonKey(name: '_id')
  final String id;
  final String code;

  /// Backend trả lowercase, giữ String gốc để serialize.
  final String status;
  final int point;

  /// "wallet" (lowercase) -> dùng getter enum bên dưới khi cần
  final String method;

  /// "tour" / "instant" ... (lowercase)
  final String type;

  @JsonKey(name: 'pickup_fee')
  final int? pickupFee;

  @JsonKey(name: 'delivery_fee')
  final int? deliveryFee;

  /// "4_seat" / "7_seat" ...
  final String vehicleType;

  /// Phút (nếu có)
  final int? duration;

  final DateTime dateStart;

  /// Có thể trùng dateStart, để nullable cho an toàn
  final DateTime? timePickUp;

  final DateTime? dateEnd;

  final String phoneCustomer;

  final LocationLiteModel pickupLocationId;
  final LocationLiteModel dropoffLocationId;

  final String userPartner;
  final UserRefModel userPartnerData;

  final bool isReminded;
  final bool isPopup;
  final bool isPopupAdmin;
  final bool isAdminSetPickup;
  final bool isPopupDriver;
  final bool isAdminWaiting;
  final bool isBroadcastedToAllDrivers;

  final DateTime createdAt;
  final DateTime updatedAt;

  @JsonKey(name: '__v')
  final int v;

  final String? userDriver;
  final UserRefModel? userDriverData;

  /// Lý do hủy/ghi chú (nếu có)
  final String? reason;

  const TripInfoModel({
    required this.id,
    required this.code,
    required this.status,
    required this.point,
    required this.method,
    required this.type,
    this.pickupFee,
    this.deliveryFee,
    required this.vehicleType,
    this.duration,
    required this.dateStart,
    this.timePickUp,
    this.dateEnd,
    required this.phoneCustomer,
    required this.pickupLocationId,
    required this.dropoffLocationId,
    required this.userPartner,
    required this.userPartnerData,
    required this.isReminded,
    required this.isPopup,
    required this.isPopupAdmin,
    required this.isAdminSetPickup,
    required this.isPopupDriver,
    required this.isAdminWaiting,
    required this.isBroadcastedToAllDrivers,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    this.userDriver,
    this.userDriverData,
    this.reason,
  });

  // JSON <-> Model
  factory TripInfoModel.fromJson(Map<String, dynamic> json) =>
      _$TripInfoModelFromJson(json);
  Map<String, dynamic> toJson() => _$TripInfoModelToJson(this);

  // ===== Convenience getters: chuyển sang enum domain mà KHÔNG sửa enum =====
  TripStatus get statusEnum => TripStatus.fromValue(status.toUpperCase());
  TripType get typeEnum => TripType.fromValue(type.toUpperCase());
  PaymentMethod get methodEnum => PaymentMethod.fromValue(method.toUpperCase());
  VehicleType get vehicleTypeEnum => VehicleType.fromValue(vehicleType);
}

@JsonSerializable()
class LocationLiteModel {
  @JsonKey(name: '_id')
  final String id;

  /// BE hiện chỉ trả "address"; nếu sau có toạ độ, bổ sung field sau.
  final String address;

  const LocationLiteModel({required this.id, required this.address});

  factory LocationLiteModel.fromJson(Map<String, dynamic> json) =>
      _$LocationLiteModelFromJson(json);
  Map<String, dynamic> toJson() => _$LocationLiteModelToJson(this);
}

@JsonSerializable()
class UserRefModel {
  final String userId;
  final String fullName;
  final String phone;

  const UserRefModel({
    required this.userId,
    required this.fullName,
    required this.phone,
  });

  factory UserRefModel.fromJson(Map<String, dynamic> json) =>
      _$UserRefModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserRefModelToJson(this);
}
