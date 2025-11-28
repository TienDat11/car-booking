part of 'account_delete_bloc.dart';

@freezed
class AccountDeleteState with _$AccountDeleteState implements BaseState {
  @Implements<BaseState>()
  const factory AccountDeleteState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _AccountDeleteState;
}
