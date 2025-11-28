import 'package:carbooking/data/model/booking/user_partner_model.dart';
import 'package:carbooking/data/model/location/location_model.dart';
import 'package:carbooking/domain/entities/booking/instant_booking_entity.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/payment_method.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:json_annotation/json_annotation.dart';
import 'base_booking_model.dart';

part 'instant_booking_model.g.dart';

@JsonSerializable(explicitToJson: true)
class InstantBookingModel extends BaseBookingModel {
  @JsonKey(name: "isWarning", defaultValue: '')
  final String? isWarning;

  @JsonKey(name: "isPopup", defaultValue: false)
  final bool? isPopup;

  @JsonKey(name: "isWarningPopup", defaultValue: false)
  final bool? isWarningPopup;

  @JsonKey(name: "isPopupAdmin", defaultValue: false)
  final bool? isPopupAdmin;

  @JsonKey(name: "isAdminSetPickup", defaultValue: false)
  final bool? isAdminSetPickup;

  @JsonKey(name: "isPopupDriver", defaultValue: false)
  final bool? isPopupDriver;

  @JsonKey(name: "isAdminWaiting", defaultValue: false)
  final bool? isAdminWaiting;

  @JsonKey(name: "isBroadcastedToAllDrivers", defaultValue: false)
  final bool? isBroadcastedToAllDrivers;

  InstantBookingModel({
    super.code,
    super.status,
    super.point,
    super.method,
    super.type,
    super.vehicleType,
    super.dateStart,
    super.phoneCustomer,
    super.pickupLocation,
    super.dropoffLocation,
    super.userPartner,
    super.userPartnerData,
    super.isReminded,
    super.listBookingAssignment,
    super.id,
    this.isWarning,
    this.isPopup,
    this.isWarningPopup,
    this.isPopupAdmin,
    this.isAdminSetPickup,
    this.isPopupDriver,
    this.isAdminWaiting,
    this.isBroadcastedToAllDrivers,
  });

  factory InstantBookingModel.fromJson(Map<String, dynamic> json) =>
      _$InstantBookingModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$InstantBookingModelToJson(this);
}

extension InstantBookingModelX on InstantBookingModel {
  InstantBookingEntity toEntity() {
    return InstantBookingEntity(
      id: id,
      code: code,
      status: TripStatus.fromValue(status),
      point: point,
      method: PaymentMethod.fromValue(method),
      type: TripType.fromValue(type),
      vehicleType: VehicleType.fromValue(vehicleType),
      dateStart: dateStart,
      phoneCustomer: phoneCustomer,
      pickupLocation: pickupLocation?.toEntity(),
      dropoffLocation: dropoffLocation?.toEntity(),
      userPartnerData: userPartnerData?.toEntity(),
    );
  }
}
