import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_driver_license_event.dart';
part 'register_driver_license_state.dart';
part 'register_driver_license_bloc.freezed.dart';

class RegisterDriverLicenseBloc
    extends BaseBloc<RegisterDriverLicenseEvent, RegisterDriverLicenseState> {
  RegisterDriverLicenseBloc() : super(RegisterDriverLicenseState()) {
    on<_InitialEvent>(_onInitial);
  }

  void _onInitial(
    _InitialEvent event,
    Emitter<RegisterDriverLicenseState> emit,
  ) {
    // handle logic
  }
}
