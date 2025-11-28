import 'package:carbooking/domain/entities/geo/location_entity.dart';
import 'package:carbooking/domain/entities/user/user_data_entity.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/enums/payment_method.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/enums/trip_type.dart';
import 'package:carbooking/domain/enums/type_price.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'airport_booking_entity.freezed.dart';

@freezed
class AirportBookingEntity with _$AirportBookingEntity {
  const factory AirportBookingEntity({
    String? id,
    String? code,
    TripStatus? status,
    int? point,
    PaymentMethod? method,
    TripType? type,
    VehicleType? vehicleType,
    DateTime? dateStart,
    String? phoneCustomer,
    LocationEntity? pickupLocation,
    LocationEntity? dropoffLocation,
    UserDataEntity? userPartnerData,
    TypePrice? typePrice,
    int? customerPrice,
    int? rosePercent,
    int? rosePrice,
    DateTime? timePickUp,
  }) = _AirportBookingEntity;
}
