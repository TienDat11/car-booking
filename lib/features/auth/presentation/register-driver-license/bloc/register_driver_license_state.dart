part of 'register_driver_license_bloc.dart';

@freezed
class RegisterDriverLicenseState with _$RegisterDriverLicenseState implements BaseState {
  @Implements<BaseState>()
  const factory RegisterDriverLicenseState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _RegisterDriverLicenseState;
}
