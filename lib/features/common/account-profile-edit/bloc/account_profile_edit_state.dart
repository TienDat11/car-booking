part of 'account_profile_edit_bloc.dart';

@freezed
class AccountProfileEditState
    with _$AccountProfileEditState
    implements BaseState {
  const factory AccountProfileEditState({
    @Default(false) bool isLoading,
    @Default(true) bool isInitialLoading,
    @Default('') String errorMessage,
    @Default(false) bool isSuccess,
    UserEntity? user,
    @Default(VehicleType.FOUR_SEAT) VehicleType selectedVehicleType,
    @Default('Toyota') String selectedVehicleBrand,
    @Default('Trắng') String selectedVehicleColor,
  }) = _AccountProfileEditState;
}
