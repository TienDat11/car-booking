import 'package:carbooking/domain/entities/trip/socket_tripInstant_entity.dart';
import 'package:carbooking/domain/repositories/trip_socket_repository.dart';
import 'package:flutter/material.dart';

class ObserveTripInstantPopup {
  final TripSocketRepository repo;
  ObserveTripInstantPopup(this.repo);

  Stream<SocketTripInstantEntity?> call() {
    debugPrint('[ObserveTripInstantPopup] Subscribing to tripInstantPopup\$()');
    return repo.tripInstantPopup$().map((event) {
      debugPrint('[ObserveTripInstantPopup] received: $event');
      return event;
    });
  }
}
