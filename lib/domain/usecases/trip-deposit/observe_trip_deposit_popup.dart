import '../../repositories/trip_socket_repository.dart';

class ObserveTripDepositPopup {
  final TripSocketRepository repo;
  ObserveTripDepositPopup(this.repo);

  /// Popup chính (server push 'trip_deposit_popup')
  Stream<List<Map<String, dynamic>>> call() => repo.tripDepositPopup$();
}
