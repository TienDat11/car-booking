import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/repositories/trip_socket_repository.dart';

class ObserveCurrentTripInstant {
  final TripSocketRepository repo;
  ObserveCurrentTripInstant(this.repo);

  /// Stream current_trip (đi ngay)
  Stream<SocketCurrentTripEntity?> call() => repo.currentTrip$();
}
