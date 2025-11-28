part of 'otp_confirm_bloc.dart';

@freezed
class OtpConfirmState with _$OtpConfirmState implements BaseState {
  @Implements<BaseState>()
  const factory OtpConfirmState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _OtpConfirmState;
}
