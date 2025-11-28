part of 'forgot_password_bloc.dart';

@freezed
class ForgotPasswordEvent extends BaseEvent with _$ForgotPasswordEvent {
  const factory ForgotPasswordEvent.initial() = _InitialEvent;
  const factory ForgotPasswordEvent.forgotPasswordRequested({
    required ForgotPasswordRequestBody request,
  }) = _ForgotPasswordRequested;
}
