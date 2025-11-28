import 'package:carbooking/domain/repositories/trip_socket_repository.dart';

class GetCurrentTripInstant {
  final TripSocketRepository repo;
  GetCurrentTripInstant(this.repo);

  /// Yêu cầu server gửi current_trip (đi ngay)
  Future<void> call() => repo.getCurrentTrip();
}
