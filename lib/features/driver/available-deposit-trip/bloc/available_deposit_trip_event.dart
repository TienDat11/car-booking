part of 'available_deposit_trip_bloc.dart';

@freezed
class AvailableDepositTripEvent extends BaseEvent
    with _$AvailableDepositTripEvent {
  const factory AvailableDepositTripEvent.initial() = _InitialEvent;
  const factory AvailableDepositTripEvent.acceptTrip(SocketDepositTripModel trip) =
      _AcceptripEvent;

  const factory AvailableDepositTripEvent.selectTripType(TripType type) =
      _SelectTripType;

  const factory AvailableDepositTripEvent.listenTripDepositList(
          List<SocketDepositTripModel> listTripDeposit) =
      _ListenTripDepositListEvent;
}
