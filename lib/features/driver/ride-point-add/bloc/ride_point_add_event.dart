part of 'ride_point_add_bloc.dart';

@freezed
class RidePointAddEvent extends BaseEvent with _$RidePointAddEvent {
  const factory RidePointAddEvent.initial() = _InitialEvent;
    const factory RidePointAddEvent.convertedAmount(int point) =
      _ConvertedAmountEvent;
}