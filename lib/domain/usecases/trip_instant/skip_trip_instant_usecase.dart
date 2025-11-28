import 'package:carbooking/domain/repositories/trip_socket_repository.dart';

class SkipTripInstantUsecase {
  final TripSocketRepository repo;
  SkipTripInstantUsecase(this.repo);

  Future<void> call(String tripId) => repo.skipTripInstant(tripId);
}
