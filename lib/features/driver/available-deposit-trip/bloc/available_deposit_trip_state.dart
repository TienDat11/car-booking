part of 'available_deposit_trip_bloc.dart';

@freezed
class AvailableDepositTripState
    with _$AvailableDepositTripState
    implements BaseState {
  @Implements<BaseState>()
  const factory AvailableDepositTripState(
          {@Default(false) bool isInitialLoading,
          @Default(false) bool isLoading,
          String? errorMessage,
          @Default(TripType.NONE) TripType tripType,
          @Default([]) List<SocketDepositTripModel> fullListTripDeposit,
          SocketDepositTripModel? trip,
          @Default([]) List<SocketDepositTripModel> listTripDeposit}) =
      _AvailableDepositTripState;
}
