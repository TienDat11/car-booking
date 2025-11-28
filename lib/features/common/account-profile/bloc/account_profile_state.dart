part of 'account_profile_bloc.dart';

@freezed
class AccountProfileState with _$AccountProfileState implements BaseState {
  const factory AccountProfileState({
    @Default(false) bool isLoading,
    @Default(false) bool isInitialLoading,
    @Default('') String errorMessage,
    UserEntity? user,
    CheckRenewStatusEntity? checkSatus,
  }) = _AccountProfileState;
}
