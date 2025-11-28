import 'package:carbooking/data/model/trip/socket_deposit_trip_model.dart';

import '../../repositories/trip_socket_repository.dart';

class ObserveTripDepositReminderPopup {
  final TripSocketRepository repo;
  ObserveTripDepositReminderPopup(this.repo);

  Stream<SocketDepositTripModel> call() => repo.tripDepositReminderPopup$();
}
