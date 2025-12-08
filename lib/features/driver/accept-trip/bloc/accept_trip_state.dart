part of 'accept_trip_bloc.dart';

@freezed
class AcceptTripState with _$AcceptTripState implements BaseState {
  @Implements<BaseState>()
  const factory AcceptTripState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    @Default('') String errorMessage,
    @Default(false) bool isEnableReceiveTrip,
    SocketTripInstantEntity? tripInstantPopupData,
    @Default(false) tripCanceled,
    String? province,
    WalletEntity? walletEntity,
    Position? currentPosition,
    RoomsChatHistoryEntity? room,
    SocketCurrentTripEntity? currentTripData,
    CheckRenewStatusEntity? checkStatus,
    SocketDepositTripModel? tripDepositReminderPopupData,
    @Default([]) List<SocketDepositTripModel> tripDeposits,
    UserEntity? userEntity,
    @Default(false) bool shouldForceClosePopup,
  }) = _AcceptTripState;
}
