part of 'driver_found_bloc.dart';

@freezed
class DriverFoundEvent extends BaseEvent with _$DriverFoundEvent {
  const factory DriverFoundEvent.initial(SocketCurrentTripEntity currentTrip) =
      _InitialEvent;
  const factory DriverFoundEvent.driverArrived() = DriverArrivedEvent;
  //lắng nghe trại thái trip
  const factory DriverFoundEvent.listenSocketCurrentTrip(
      SocketCurrentTripEntity currentTrip) = _ListenSocketCurrentTripEvent;

  const factory DriverFoundEvent.cancelTrip() = _CancelTripEvent;

  const factory DriverFoundEvent.receiveNewRoom(RoomsChatHistoryEntity newRoom) =
      _ReceiveNewRoomEvent;
}
