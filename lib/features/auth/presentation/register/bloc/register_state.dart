part of 'register_bloc.dart';
@freezed
class RegisterState with _$RegisterState implements BaseState {
  @Implements<BaseState>()
  const factory RegisterState({
    @Default(false) bool isInitialLoading,
    @Default(false) bool isLoading,
    String? errorMessage,
     VehicleType? selectedVehicleType,
    String? selectedVehicleBrand, // <-- sửa lại nullable
    String? selectedVehicleColor, // <-- sửa lại nullable
  }) = _RegisterState;
}
