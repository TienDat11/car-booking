part of 'upcoming_ride_detail_bloc.dart';

@freezed
class UpcomingRideDetailState
    with _$UpcomingRideDetailState
    implements BaseState {
  @Implements<BaseState>()
  const factory UpcomingRideDetailState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    @Default('') String errorMessage,
    TripDetailEntity? tripDetail,
  }) = _UpcomingRideDetailState;
}
