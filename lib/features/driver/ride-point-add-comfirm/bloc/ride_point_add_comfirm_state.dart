part of 'ride_point_add_comfirm_bloc.dart';

@freezed
class RidePointAddComfirmState with _$RidePointAddComfirmState implements BaseState {
  @Implements<BaseState>()
  const factory RidePointAddComfirmState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    String? errorMessage,
    List<PaymentInfoEntity>? paymentInfo,
  }) = _RidePointAddComfirmState;
}
