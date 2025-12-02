import 'package:carbooking/core/socket/socket_client.dart';
import 'package:carbooking/data/model/trip/socket_deposit_trip_model.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/entities/trip/socket_tripInstant_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_popup_closed_entity.dart';
import 'package:carbooking/domain/enums/cancel_reason_type.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/repositories/trip_socket_repository.dart';

class TripSocketRepositoryImpl implements TripSocketRepository {
  final SocketClient client;

  TripSocketRepositoryImpl(this.client);

  @override
  Future<void> updateTripStatus(String tripId, String status) async {
    client.tripHandler.updateTripStatus(client, tripId, status);
  }

  @override
  Future<void> cancelTripDeposit(String tripId) async {
    client.tripHandler.cancelTripDeposit(client, tripId);
  }

  @override
  Future<void> showTripDeposit(int limit, int offset) async {
    client.tripHandler.showTripDeposit(client, limit, offset);
  }

  @override
  Future<void> skipTripDeposit(String tripId) async {
    client.tripHandler.skipTripDeposit(client, tripId);
  }

  @override
  Future<void> updateTripInstantStatus(String tripId, TripStatus status,
      CancelReasonType? cancelReasonType) async {
    client.tripHandler
        .updateTripInstantStatus(client, tripId, status, cancelReasonType);
  }

  @override
  Future<void> skipTripInstant(String tripId) async {
    client.tripHandler.skipTripInstant(client, tripId);
  }

  @override
  Future<void> updateUserLocation(
      double lat, double lng, String province) async {
    client.tripHandler.updateUserLocation(client, lat, lng, province);
  }

  @override
  Future<void> getCurrentTrip() async {
    client.tripHandler.getCurrentTrip(client);
  }

  @override
  Stream<List<SocketDepositTripModel>> tripDeposit$() {
    return client.tripHandler.tripDeposit$;
  }

  @override
  Stream<SocketDepositTripModel> tripDepositReminderPopup$() {
    return client.tripHandler.tripDepositReminderPopup$;
  }

  @override
  Stream<List<Map<String, dynamic>>> tripDepositPopup$() {
    return client.tripHandler.tripDepositPopup$;
  }

  @override
  Stream<SocketTripInstantEntity?> tripInstantPopup$() {
    return client.tripHandler.tripInstantPopup$;
  }

  @override
  Stream<SocketCurrentTripEntity?> currentTrip$() {
    return client.tripHandler.currentTrip$;
  }

  @override
  Stream<Map<String, dynamic>> userLocation$() {
    return client.tripHandler.userLocation$;
  }

  @override
  Stream<TripPopupClosedEntity> tripPopupClosed$() {
    return client.tripHandler.tripPopupClosed$;
  }
}
