import 'package:carbooking/data/model/trip/socket_deposit_trip_model.dart';

import '../../repositories/trip_socket_repository.dart';

class ObserveTripDepositUsecase {
  final TripSocketRepository repo;
  ObserveTripDepositUsecase(this.repo);

  Stream<List<SocketDepositTripModel>> call() => repo.tripDeposit$();
}
