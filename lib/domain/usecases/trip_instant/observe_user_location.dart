import 'package:carbooking/domain/repositories/trip_socket_repository.dart';

class ObserveUserLocation {
  final TripSocketRepository repo;
  ObserveUserLocation(this.repo);

  /// Stream user_location (server push toạ độ người dùng)
  Stream<Map<String, dynamic>> call() => repo.userLocation$();
}
