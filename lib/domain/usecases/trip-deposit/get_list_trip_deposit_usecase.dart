import 'package:carbooking/data/model/trip/socket_deposit_trip_model.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/repositories/trip_socket_repository.dart';

class GetListTripDepositUsecase {
  final TripSocketRepository repo;

  GetListTripDepositUsecase(this.repo);

  Stream<List<SocketDepositTripModel>> call(int limit, int offset) {
    return repo.tripDeposit$();
  }
}
