part of 'register_bloc.dart';

@freezed
class RegisterEvent extends BaseEvent with _$RegisterEvent {
  const factory RegisterEvent.initial() = _InitialEvent;
  const factory RegisterEvent.registerRequestEvent(RegisterBody request) =
      _RegisterRequestEvent;

  const factory RegisterEvent.vehicleTypeChanged(VehicleType type) =
      _VehicleTypeChanged;
  const factory RegisterEvent.vehicleBrandChanged(String brand) =
      _VehicleBrandChanged;
  const factory RegisterEvent.vehicleColorChanged(String color) =
      _VehicleColorChanged;
}
