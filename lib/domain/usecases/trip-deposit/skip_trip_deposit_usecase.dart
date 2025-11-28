import '../../repositories/trip_socket_repository.dart';

class SkipTripDepositUsecase {
  final TripSocketRepository repo;
  SkipTripDepositUsecase(this.repo);

  Future<void> call(String tripId) => repo.skipTripDeposit(tripId);
}
