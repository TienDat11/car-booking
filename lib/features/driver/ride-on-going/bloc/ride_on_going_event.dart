part of 'ride_on_going_bloc.dart';

@freezed
class RideOnGoingEvent extends BaseEvent with _$RideOnGoingEvent {
  const factory RideOnGoingEvent.initial(
      SocketCurrentTripEntity socketCurrentTripEntity) = _InitialEvent;

  // lắng nghe socket current trip
  const factory RideOnGoingEvent.onListenSocketCurrentTrip(
          SocketCurrentTripEntity? socketCurrentTripEntity) =
      _OnListenSocketCurrentTrip;

  // cập nhật trip status lên server
  const factory RideOnGoingEvent.updateTripStatus(
      TripStatus tripStatus, String? tripId) = _UpdateTripStatusEvent;
}
