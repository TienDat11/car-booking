import 'package:carbooking/data/request/booking/booking_instant_body.dart';

import 'package:carbooking/domain/entities/booking/instant_booking_entity.dart';
import 'package:carbooking/domain/repositories/trip_repository.dart';

class CarBookingInstantUsecase {
  final TripRepository tripRepository;

  CarBookingInstantUsecase({required this.tripRepository});

  Future<InstantBookingEntity> call(BookingInstantBody body) {
    return tripRepository.bookNow(body);
  }
}
