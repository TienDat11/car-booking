part of 'otp_confirm_bloc.dart';

@freezed
class OtpConfirmEvent extends BaseEvent with _$OtpConfirmEvent {
  const factory OtpConfirmEvent.initial() = _InitialEvent;
  const factory OtpConfirmEvent.submitVerifyOtp(ForgotPasswordVerifyBody body) =
      _SubmitVerifyOtpEvent;
}
