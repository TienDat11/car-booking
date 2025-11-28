import 'package:carbooking/data/model/trip/trip_detail_model.dart';
import 'package:carbooking/data/request/booking/booking_airport_body.dart';
import 'package:carbooking/data/request/booking/booking_tour_body.dart';
import 'package:carbooking/data/request/booking/booking_instant_body.dart';
import 'package:carbooking/data/request/update_trip_status_request.dart';
import 'package:carbooking/domain/entities/booking/airport_booking_entity.dart';

import 'package:carbooking/domain/entities/booking/booking_activity_history_entity.dart';
import 'package:carbooking/domain/entities/booking/instant_booking_entity.dart';
import 'package:carbooking/domain/entities/booking/tour_booking_entity.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_detail_entity.dart';
import 'package:carbooking/domain/entities/trip/update_trip_status_entity.dart';

abstract class TripRepository {
  Future<AirportBookingEntity> bookAirport(BookingAirportBody body);
  Future<TourBookingEntity> bookTour(BookingTourBody booking);
  Future<InstantBookingEntity> bookNow(BookingInstantBody body);
  Future<BookingActivityHistoryEntity> getTripById(String id);
  Future<UpdateTripStatusEntity> updateTripStatus(
      String id, UpdateTripStatusRequest body);
  Future<List<BookingActivityHistoryEntity>> getbookingHistory({
    required int limit,
    required int offset,
  });
  Future<List<BookingActivityHistoryEntity>> getScheduleRides({
    required int limit,
    required int offset,
  });
  Future<TripDetailEntity?> getTripDetail(String id);
  Future<String> setChatRoomId(String tripId, String roomId);
  Future<SocketCurrentTripEntity> getCurrentTrip();
}
