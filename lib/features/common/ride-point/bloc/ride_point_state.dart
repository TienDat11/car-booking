part of 'ride_point_bloc.dart';

@freezed
class RidePointState with _$RidePointState implements BaseState {
  @Implements<BaseState>()
  const factory RidePointState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialLoading,
    @Default('') String errorMessage,
    @Default(false) bool isMoreLoading,
    @Default(false) bool hasMore,
    @Default([]) List<WalletHistoryEntity> walletHistory,
    WalletEntity? wallet,
    @Default('') String currentUserId,
  }) = _RidePointState;
}
