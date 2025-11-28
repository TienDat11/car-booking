import 'package:carbooking/data/model/booking/user_partner_model.dart';
import 'package:carbooking/data/model/location/location_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'base_booking_model.g.dart';

@JsonSerializable(explicitToJson: true)
class BaseBookingModel {
  @JsonKey(name: "code")
  final String? code;

  @JsonKey(name: "status")
  final String? status;

  @JsonKey(name: "point")
  final int? point;

  @JsonKey(name: "method")
  final String? method;

  @JsonKey(name: "type")
  final String? type;

  @JsonKey(name: "vehicleType")
  final String? vehicleType;

  @JsonKey(name: "dateStart")
  final DateTime? dateStart;

  @JsonKey(name: "phoneCustomer")
  final String? phoneCustomer;

  @JsonKey(name: "pickupLocationId")
  final LocationModel? pickupLocation;

  @JsonKey(name: "dropoffLocationId")
  final LocationModel? dropoffLocation;

  @JsonKey(name: "userPartner")
  final String? userPartner;

  @JsonKey(name: "userPartnerData")
  final UserDataModel? userPartnerData;

  @JsonKey(name: "isReminded", defaultValue: false)
  final bool? isReminded;

  @JsonKey(name: "listBookingAssignment", defaultValue: [])
  final List<dynamic>? listBookingAssignment;

  @JsonKey(name: "id")
  final String? id;

  BaseBookingModel({
    this.code,
    this.status,
    this.point,
    this.method,
    this.type,
    this.vehicleType,
    this.dateStart,
    this.phoneCustomer,
    this.pickupLocation,
    this.dropoffLocation,
    this.userPartner,
    this.userPartnerData,
    this.isReminded,
    this.listBookingAssignment,
    this.id,
  });

  factory BaseBookingModel.fromJson(Map<String, dynamic> json) =>
      _$BaseBookingModelFromJson(json);

  Map<String, dynamic> toJson() => _$BaseBookingModelToJson(this);
}
