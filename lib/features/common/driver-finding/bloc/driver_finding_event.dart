part of 'driver_finding_bloc.dart';

@freezed
class DriverFindingEvent extends BaseEvent with _$DriverFindingEvent {
  const factory DriverFindingEvent.initial(String tripId) = _InitialEvent;

  // chuyển tới màn hình hủy chuyến
  const factory DriverFindingEvent.cancelTrip() = _CancelTripEvent;
  const factory DriverFindingEvent.updateTripCurrent(
      SocketCurrentTripEntity currentTrip) = _UpdateTripCurrent;
  const factory DriverFindingEvent.receiveNewRoom(
      RoomsChatHistoryEntity newRoom) = _ReceiveNewRoomEvent;
}
