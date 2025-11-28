import 'package:carbooking/data/request/booking/base_booking_body.dart';
import 'package:carbooking/data/request/location/location_body.dart';
import 'package:json_annotation/json_annotation.dart';
part 'booking_instant_body.g.dart';

@JsonSerializable(explicitToJson: true)
class BookingInstantBody extends BaseBookingBody {
  const BookingInstantBody({
    required super.vehicleType,
    required super.phone,
    required super.pickupLocation,
    required super.dropoffLocation,
  });

  factory BookingInstantBody.fromJson(Map<String, dynamic> json) =>
      _$BookingInstantBodyFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$BookingInstantBodyToJson(this);
}
