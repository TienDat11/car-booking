// file: update_trip_status_model.dart
import 'package:carbooking/data/model/booking/user_partner_model.dart';
import 'package:carbooking/domain/entities/trip/update_trip_status_entity.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/payment_method.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_trip_status_model.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateTripStatusModel {
  @JsonKey(name: '_id', defaultValue: '')
  final String id;

  @JsonKey(defaultValue: '')
  final String code;
  @JsonKey(defaultValue: '')
  final String status;
  @JsonKey(defaultValue: 0)
  final int point;
  @JsonKey(defaultValue: '')
  final String method;
  @JsonKey(defaultValue: '')
  final String type;
  @JsonKey(defaultValue: '')
  final String vehicleType;

  final DateTime dateStart;

  @JsonKey(defaultValue: '')
  final String phoneCustomer;

  @JsonKey(defaultValue: '')
  final String pickupLocationId;
  @JsonKey(defaultValue: '')
  final String dropoffLocationId;

  @JsonKey(defaultValue: '')
  final String userPartner;

  final UserDataModel userPartnerData;

  @JsonKey(defaultValue: false)
  final bool isReminded;
  @JsonKey(defaultValue: false)
  final bool isPopup;
  @JsonKey(defaultValue: false)
  final bool isPopupAdmin;
  @JsonKey(defaultValue: false)
  final bool isAdminSetPickup;
  @JsonKey(defaultValue: false)
  final bool isPopupDriver;
  @JsonKey(defaultValue: false)
  final bool isAdminWaiting;

  final DateTime createdAt;

  @JsonKey(defaultValue: false)
  final bool isBroadcastedToAllDrivers;

  final DateTime updatedAt;

  @JsonKey(name: '__v', defaultValue: 0)
  final int v;

  const UpdateTripStatusModel({
    required this.id,
    required this.code,
    required this.status,
    required this.point,
    required this.method,
    required this.type,
    required this.vehicleType,
    required this.dateStart,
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
    required this.createdAt,
    required this.isBroadcastedToAllDrivers,
    required this.updatedAt,
    required this.v,
  });

  /// JSON -> Model
  factory UpdateTripStatusModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateTripStatusModelFromJson(json);

  /// Model -> JSON
  Map<String, dynamic> toJson() => _$UpdateTripStatusModelToJson(this);

  UpdateTripStatusEntity toEntity() => UpdateTripStatusEntity(
        id: id,
        code: code,
        status: TripStatus.fromValue(status),
        point: point,
        method: PaymentMethod.fromValue(method),
        type: TripType.fromValue(type),
        vehicleType: VehicleType.fromValue(vehicleType),
        dateStart: dateStart,
        phoneCustomer: phoneCustomer,
        pickupLocationId: pickupLocationId,
        dropoffLocationId: dropoffLocationId,
        userPartner: userPartner,
        userPartnerData: userPartnerData.toEntity(),
        isReminded: isReminded,
        isPopup: isPopup,
        isPopupAdmin: isPopupAdmin,
        isAdminSetPickup: isAdminSetPickup,
        isPopupDriver: isPopupDriver,
        isAdminWaiting: isAdminWaiting,
        createdAt: createdAt,
        isBroadcastedToAllDrivers: isBroadcastedToAllDrivers,
        updatedAt: updatedAt,
        v: v,
      );
}
