part of 'reset_password_bloc.dart';

@freezed
class ResetPasswordState with _$ResetPasswordState implements BaseState {
  @Implements<BaseState>()
  const factory ResetPasswordState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _ResetPasswordState;
}
