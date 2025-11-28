part of 'ride_point_transfer_confirm_bloc.dart';

@freezed
class RidePointTransferConfirmState
    with _$RidePointTransferConfirmState
    implements BaseState {
  @Implements<BaseState>()
  const factory RidePointTransferConfirmState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialLoading,
    String? errorMessage,
  }) = _RidePointTransferConfirmState;
}
