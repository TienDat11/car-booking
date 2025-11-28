import '../../repositories/trip_socket_repository.dart';

class CancelTripDepositUsecase {
  final TripSocketRepository repo;
  CancelTripDepositUsecase(this.repo);

  Future<void> call(String tripId) => repo.cancelTripDeposit(tripId);
}
