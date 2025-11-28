import 'package:carbooking/data/request/booking/booking_airport_body.dart';
import 'package:carbooking/domain/entities/booking/airport_booking_entity.dart';

import 'package:carbooking/domain/repositories/trip_repository.dart';

class CarBookingAirportUsecase {
  final TripRepository tripRepository;

  CarBookingAirportUsecase({required this.tripRepository});

  Future<AirportBookingEntity> call(BookingAirportBody body) {
    return tripRepository.bookAirport(body);
  }
}
