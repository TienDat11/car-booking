import 'package:carbooking/data/request/location/location_body.dart';
import 'package:json_annotation/json_annotation.dart';

abstract class BaseBookingBody {
  @JsonKey(name: 'vehicleType')
  final String vehicleType;
  @JsonKey(name: 'phone')
  final String phone;
  @JsonKey(name: 'pickupLocationId')
  final LocationBody pickupLocation;

  @JsonKey(name: 'dropoffLocationId')
  final LocationBody dropoffLocation;

  const BaseBookingBody({
    required this.vehicleType,
    required this.phone,
    required this.pickupLocation,
    required this.dropoffLocation,
  });

  Map<String, dynamic> toJson();
}
