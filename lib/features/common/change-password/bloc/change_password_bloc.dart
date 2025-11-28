import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/data/request/auth/change_password_body.dart';
import 'package:carbooking/domain/usecases/storage/clear_storage_usecase.dart';
import 'package:carbooking/domain/usecases/user/change_password_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'change_password_event.dart';
part 'change_password_state.dart';
part 'change_password_bloc.freezed.dart';

class ChangePasswordBloc
    extends BaseBloc<ChangePasswordEvent, ChangePasswordState> {
  final ClearStorageUsecase clearStorageUsecase;
  final ChangePasswordUsecase changePasswordUsecase;
  final AppRouter router;
  ChangePasswordBloc(
      {required this.changePasswordUsecase, required this.router, required this.clearStorageUsecase})
      : super(ChangePasswordState()) {
    on<_InitialEvent>(_onInitial);
    on<_ChangePasswordSubmitEvent>(_onChangePasswordRequest);
  }
  Future<void> _onInitial(
      _InitialEvent event, Emitter<ChangePasswordState> emit) async {
    emit(state.copyWith(isInitialLoading: true));
    // Simulate initial loading
    await Future.delayed(const Duration(seconds: 1));
    emit(state.copyWith(isInitialLoading: false));
  }

  Future<void> _onChangePasswordRequest(
    _ChangePasswordSubmitEvent event,
    Emitter<ChangePasswordState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: ''));

    try {
      await changePasswordUsecase(event.body);
      clearStorageUsecase();
      router.replace(ChangePasswordSuccessRoute());
      emit(state.copyWith(isLoading: false));
    } on AppException catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.message,
      ));
    }
  }
}
