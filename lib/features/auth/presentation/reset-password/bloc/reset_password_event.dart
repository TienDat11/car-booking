part of 'reset_password_bloc.dart';

@freezed
class ResetPasswordEvent extends BaseEvent with _$ResetPasswordEvent {
  const factory ResetPasswordEvent.initial() = _InitialEvent;
  const factory ResetPasswordEvent.submitResetPassword(
      ForgotPasswordResetBody body) = _SubmitResetPasswordEvent;
}
