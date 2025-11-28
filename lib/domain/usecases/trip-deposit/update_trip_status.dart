import '../../repositories/trip_socket_repository.dart';

class UpdateTripDepositStatus {
  final TripSocketRepository repo;
  UpdateTripDepositStatus(this.repo);

  /// status: 'waiting' | 'found' | 'coming' | 'progress' | 'completed' | 'canceled'
  Future<void> call({required String tripId, required String status}) {
    return repo.updateTripStatus(tripId, status);
  }
}
