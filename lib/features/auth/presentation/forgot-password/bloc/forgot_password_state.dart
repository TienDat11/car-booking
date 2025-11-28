part of 'forgot_password_bloc.dart';

@freezed
class ForgotPasswordState with _$ForgotPasswordState implements BaseState {
  @Implements<BaseState>()
  const factory ForgotPasswordState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _ForgotPasswordState;
}
