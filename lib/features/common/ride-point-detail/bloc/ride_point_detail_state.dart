part of 'ride_point_detail_bloc.dart';

@freezed
class RidePointDetailState with _$RidePointDetailState implements BaseState {
  @Implements<BaseState>()
  const factory RidePointDetailState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialLoading,
    @Default('') String errorMessage,
    WalletHistoryEntity? walletHistoryDetail,
  }) = _RidePointDetailState;
}
