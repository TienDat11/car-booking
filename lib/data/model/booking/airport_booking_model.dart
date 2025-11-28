import 'package:carbooking/data/model/booking/user_partner_model.dart';
import 'package:carbooking/data/model/location/location_model.dart';
import 'package:carbooking/domain/entities/booking/airport_booking_entity.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/payment_method.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:carbooking/domain/enums/type_price.dart';
import 'package:json_annotation/json_annotation.dart';
import 'base_booking_model.dart';

part 'airport_booking_model.g.dart';

@JsonSerializable(explicitToJson: true)
class AirportBookingModel extends BaseBookingModel {
  @JsonKey(name: "typePrice")
  final String? typePrice;

  @JsonKey(name: "customer_price")
  final int? customerPrice;

  @JsonKey(name: "rose_percent")
  final int? rosePercent;

  @JsonKey(name: "rose_price")
  final int? rosePrice;

  @JsonKey(name: "timePickUp")
  final DateTime? timePickUp;

  AirportBookingModel({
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
    this.typePrice,
    this.customerPrice,
    this.rosePercent,
    this.rosePrice,
    this.timePickUp,
  });

  factory AirportBookingModel.fromJson(Map<String, dynamic> json) =>
      _$AirportBookingModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AirportBookingModelToJson(this);
}

extension AirportBookingModelX on AirportBookingModel {
  AirportBookingEntity toEntity() {
    return AirportBookingEntity(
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
      typePrice: TypePrice.fromValue(typePrice),
      customerPrice: customerPrice,
      rosePercent: rosePercent,
      rosePrice: rosePrice,
      timePickUp: timePickUp,
    );
  }
}
