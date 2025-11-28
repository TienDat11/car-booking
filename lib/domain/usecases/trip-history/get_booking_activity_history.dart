import 'package:carbooking/domain/entities/booking/booking_activity_history_entity.dart';
import 'package:carbooking/domain/repositories/trip_repository.dart';

class GetBookingHistoryUsecase {
  final TripRepository _tripRepository;

  GetBookingHistoryUsecase({required TripRepository tripRepository})
      : _tripRepository = tripRepository;

  Future<List<BookingActivityHistoryEntity>> call(
      {required int limit, required int offset}) {
    return _tripRepository.getbookingHistory(
      limit: limit,
      offset: offset,
    );
  }
}
