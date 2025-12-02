import 'package:carbooking/domain/entities/trip/trip_popup_closed_entity.dart';
import 'package:carbooking/domain/repositories/trip_socket_repository.dart';
import 'package:flutter/cupertino.dart';

class ObserveTripPopupClosed {
  final TripSocketRepository repo;
  ObserveTripPopupClosed(this.repo);

  Stream<TripPopupClosedEntity> call() {
    debugPrint('[ObserveTripPopupClosed] Subscribing to tripPopupClosed\$()');
    return repo.tripPopupClosed$().where((event) => event.isValid);
  }
}
