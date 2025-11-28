part of 'ride_point_transfer_bloc.dart';

@freezed
class RidePointTransferState with _$RidePointTransferState implements BaseState {
  @Implements<BaseState>()
  const factory RidePointTransferState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialLoading,
    @Default(false) bool isFindingUsername, // 👈 loading khi tìm tên
    @Default('') String? errorMessage,
    @Default('') String receiverName, // 👈 tên người nhận
    @Default('') String phoneInput, // 👈 sđt người nhận
  }) = _RidePointTransferState;
}
