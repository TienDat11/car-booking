import 'package:carbooking/data/request/booking/booking_tour_body.dart';

import 'package:carbooking/domain/entities/booking/tour_booking_entity.dart';
import 'package:carbooking/domain/repositories/trip_repository.dart';
import 'package:flutter/widgets.dart';

class CarBookingTourUsecase {
  final TripRepository tripRepository;

  CarBookingTourUsecase({required this.tripRepository});
  Future<TourBookingEntity> call(BookingTourBody booking) {
    return tripRepository.bookTour(booking);
  }
}
