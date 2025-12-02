import 'package:carbooking/data/model/trip/socket_deposit_trip_model.dart';
import 'package:carbooking/domain/entities/trip/socket_current_trip_entity.dart';
import 'package:carbooking/domain/entities/trip/socket_tripInstant_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_popup_closed_entity.dart';
import 'package:carbooking/domain/enums/cancel_reason_type.dart';
import 'package:carbooking/domain/enums/trip_status.dart';

abstract class TripSocketRepository {
  Future<void> updateTripStatus(String tripId, String status);
  Future<void> cancelTripDeposit(String tripId);
  Future<void> showTripDeposit(int limit, int offset);
  Future<void> skipTripDeposit(String tripId);
  Future<void> updateTripInstantStatus(
      String tripId, TripStatus status, CancelReasonType? cancelReasonType);
  Future<void> skipTripInstant(String tripId);
  Future<void> updateUserLocation(double lat, double lng, String province);
  Future<void> getCurrentTrip();
  Stream<List<SocketDepositTripModel>> tripDeposit$();
  Stream<SocketDepositTripModel> tripDepositReminderPopup$();
  Stream<List<Map<String, dynamic>>> tripDepositPopup$();
  Stream<SocketTripInstantEntity?> tripInstantPopup$();
  Stream<SocketCurrentTripEntity?> currentTrip$();
  Stream<Map<String, dynamic>> userLocation$();
  Stream<TripPopupClosedEntity> tripPopupClosed$();
}
