import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/data/request/update_account_profile_body.dart';
import 'package:carbooking/domain/enums/enum.dart';
import 'package:carbooking/domain/usecases/user/get_account-profile_usecase.dart';
import 'package:carbooking/domain/usecases/user/patch_account_profile_usecase.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/features/common/account-profile-edit/account_profile_edit_screen.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_profile_edit_event.dart';
part 'account_profile_edit_state.dart';
part 'account_profile_edit_bloc.freezed.dart';

class AccountProfileEditBloc
    extends BaseBloc<AccountProfileEditEvent, AccountProfileEditState> {
  final PatchAccountProfileUsecase patchAccountProfileUsecase;
  final GetAccountProfileUsecase getAccountProfileUsecase;

  AccountProfileEditBloc({
    required this.patchAccountProfileUsecase,
    required this.getAccountProfileUsecase,
  }) : super(const AccountProfileEditState()) {
    on<_InitialEvent>(_onInitial);
    on<_SubmitEvent>(_onSubmit);
    on<_VehicleTypeChangedEvent>(_onVehicleTypeChanged);
    on<_VehicleBrandChangedEvent>(_onVehicleBrandChanged);
    on<_VehicleColorChangedEvent>(_onVehicleColorChanged);
  }

  Future<void> _onInitial(
      _InitialEvent event, Emitter<AccountProfileEditState> emit) async {
    emit(state.copyWith(isInitialLoading: true));
    try {
      final user = await getAccountProfileUsecase();
      print(user.toString());
      emit(state.copyWith(
        user: user,
        selectedVehicleType: user.vehicleType,
        selectedVehicleBrand: user.vehicleBrand,
        selectedVehicleColor: user.vehicleColor,
        isInitialLoading: false,
      ));
    } on AppException catch (e) {
      emit(state.copyWith(errorMessage: e.message, isInitialLoading: false));
    }
  }

  Future<void> _onSubmit(
      _SubmitEvent event, Emitter<AccountProfileEditState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: '', isSuccess: false));
    try {
      await patchAccountProfileUsecase(event.body);
      emit(state.copyWith(isLoading: false, isSuccess: true));
    } on AppException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.message));
    }
  }

  void _onVehicleTypeChanged(
      _VehicleTypeChangedEvent event, Emitter<AccountProfileEditState> emit) {
    emit(state.copyWith(selectedVehicleType: event.vehicleType));
  }

  void _onVehicleBrandChanged(
      _VehicleBrandChangedEvent event, Emitter<AccountProfileEditState> emit) {
    emit(state.copyWith(selectedVehicleBrand: event.vehicleBrand));
  }

  void _onVehicleColorChanged(
      _VehicleColorChangedEvent event, Emitter<AccountProfileEditState> emit) {
    emit(state.copyWith(selectedVehicleColor: event.vehicleColor));
  }
}
