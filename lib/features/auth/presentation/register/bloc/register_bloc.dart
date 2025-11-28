// Flutter imports:
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/toast_utils.dart';
import 'package:carbooking/data/request/auth/register_body.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/usecases/auth/auth_usecase.dart';
import 'package:carbooking/features/auth/presentation/register/register_screen.dart';

// Package imports:
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/utils/log_utils.dart';

part 'register_event.dart';
part 'register_state.dart';
part 'register_bloc.freezed.dart';

class RegisterBloc extends BaseBloc<RegisterEvent, RegisterState> {
  final AppRouter router;
  final RegisterUseCase registerUseCase;

  RegisterBloc({required this.router, required this.registerUseCase})
      : super(const RegisterState()) {
    on<_InitialEvent>(_onInitial);
    on<_RegisterRequestEvent>(_onRegisterRequest);
    on<_VehicleTypeChanged>(_onVehicleTypeChanged);
    on<_VehicleBrandChanged>(_onVehicleBrandChanged);
    on<_VehicleColorChanged>(_onVehicleColorChanged);
  }
}

extension HandleBloc on RegisterBloc {
  void _onInitial(_InitialEvent event, Emitter<RegisterState> emit) {
    emit(state.copyWith(
      errorMessage: '',
    ));
  }

  void _onRegisterRequest(
    _RegisterRequestEvent event,
    Emitter<RegisterState> emit,
  ) async {
    LogUtils.methodIn();
    emit(state.copyWith(isLoading: true, errorMessage: ''));

    try {
      await registerUseCase(event.request);
      emit(state.copyWith(isLoading: false));
      router.replaceAll([const RegisterSuccessRoute()]);
    } on AppException catch (e) {
      emit(state.copyWith(isLoading: false));
      ToastUtils.showError(e.message);
    }
  }

  void _onVehicleTypeChanged(
      _VehicleTypeChanged event, Emitter<RegisterState> emit) {
    emit(state.copyWith(selectedVehicleType: event.type));
  }

  void _onVehicleBrandChanged(
      _VehicleBrandChanged event, Emitter<RegisterState> emit) {
    emit(state.copyWith(selectedVehicleBrand: event.brand));
  }

  void _onVehicleColorChanged(
      _VehicleColorChanged event, Emitter<RegisterState> emit) {
    emit(state.copyWith(selectedVehicleColor: event.color));
  }
}
