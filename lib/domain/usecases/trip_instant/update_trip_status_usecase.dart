import 'package:carbooking/domain/enums/cancel_reason_type.dart';
import 'package:carbooking/domain/enums/trip_status.dart';
import 'package:carbooking/domain/repositories/trip_socket_repository.dart';

class UpdateTripStatusUsecase {
  final TripSocketRepository repo;
  UpdateTripStatusUsecase(this.repo);

  Future<void> call(
      {required String tripId,
      required TripStatus status,
      CancelReasonType? cancelReasonType}) {
    return repo.updateTripInstantStatus(tripId, status, cancelReasonType);
  }
}
