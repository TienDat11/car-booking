import '../../repositories/trip_socket_repository.dart';

class GetCurrentTripDeposit {
  final TripSocketRepository repo;
  GetCurrentTripDeposit(this.repo);

  /// Yêu cầu server gửi current_trip (đặt trước)
  Future<void> call() => repo.getCurrentTrip();
}
