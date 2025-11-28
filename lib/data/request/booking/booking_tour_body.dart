import 'package:carbooking/core/utils/json_annotation.dart';
import 'package:carbooking/data/request/booking/base_booking_body.dart';
import 'package:carbooking/data/request/location/location_body.dart';
import 'package:carbooking/domain/enums/trip_scope.dart';
import 'package:carbooking/domain/enums/trip_tour_booking_type.dart';
import 'package:json_annotation/json_annotation.dart';
part 'booking_tour_body.g.dart';

@JsonSerializable(explicitToJson: true)
class BookingTourBody extends BaseBookingBody {
  @JsonKey(name: 'duration')
  final int duration;

  @utcDateTimeConverter // ✅ ÁP DỤNG CONVERTER
  @JsonKey(name: 'dateStart')
  final DateTime dateStart;

  @utcDateTimeConverter // ✅ ÁP DỤNG CONVERTER
  @JsonKey(name: 'dateEnd')
  final DateTime dateEnd;

  @utcDateTimeConverter // ✅ ÁP DỤNG CONVERTER
  @JsonKey(name: 'timePickUp')
  final DateTime timePickUp;

  @JsonKey(name: 'typePrice')
  final String typePrice;
  @JsonKey(name: 'customer_price')
  final int? customerPrice;
  @JsonKey(name: 'rose_price')
  final int? rosePrice;
  @JsonKey(name: 'typeTour')
  final String typeTour;

  const BookingTourBody({
    required super.vehicleType,
    required super.phone,
    required super.pickupLocation,
    required super.dropoffLocation,
    required this.duration,
    required this.dateStart,
    required this.dateEnd,
    required this.timePickUp,
    required this.typePrice,
    this.customerPrice,
    this.rosePrice,
    required this.typeTour,
  });

  factory BookingTourBody.fromJson(Map<String, dynamic> json) =>
      _$BookingTourBodyFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$BookingTourBodyToJson(this);
}
