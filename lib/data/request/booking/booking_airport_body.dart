import 'package:carbooking/core/utils/json_annotation.dart';
import 'package:carbooking/data/request/booking/base_booking_body.dart';
import 'package:carbooking/data/request/location/location_body.dart';
import 'package:json_annotation/json_annotation.dart';

part 'booking_airport_body.g.dart';

@JsonSerializable(explicitToJson: true)
class BookingAirportBody extends BaseBookingBody {
  @utcDateTimeConverter
  @JsonKey(name: 'dateStart')
  final DateTime dateStart;
  @utcDateTimeConverter
  @JsonKey(name: 'timePickUp')
  final DateTime timePickUp;

  /// "cash" | "percent"
  @JsonKey(name: 'typePrice')
  final String? typePrice;

  /// VND
  @JsonKey(name: 'customer_price')
  final int? customerPrice;

  /// VND
  @JsonKey(name: 'rose_price')
  final int? rosePrice;

  const BookingAirportBody({
    required super.vehicleType,
    required super.phone,
    required this.dateStart,
    required this.timePickUp,
    this.typePrice,
    this.customerPrice,
    this.rosePrice,
    required super.pickupLocation,
    required super.dropoffLocation,
  });

  factory BookingAirportBody.fromJson(Map<String, dynamic> json) =>
      _$BookingAirportBodyFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$BookingAirportBodyToJson(this);
}
