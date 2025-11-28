import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/data/request/auth/forgot_password_reset_body.dart';
import 'package:carbooking/data/request/auth/forgot_password_verify_body.dart';
import 'package:carbooking/domain/usecases/auth/auth_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_password_event.dart';
part 'reset_password_state.dart';
part 'reset_password_bloc.freezed.dart';

class ResetPasswordBloc
    extends BaseBloc<ResetPasswordEvent, ResetPasswordState> {
  final ForgotPasswordResetUseCase forgotPasswordResetUseCase;
  final AppRouter router;

  ResetPasswordBloc({
    required this.router,
    required this.forgotPasswordResetUseCase,
  }) : super(const ResetPasswordState()) {
    on<_InitialEvent>(_onInitial);
    on<_SubmitResetPasswordEvent>(_onSubmitResetPassword);
  }

  void _onInitial(_InitialEvent event, Emitter<ResetPasswordState> emit) {}
  Future<void> _onSubmitResetPassword(
    _SubmitResetPasswordEvent event,
    Emitter<ResetPasswordState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: ''));

    try {
      await forgotPasswordResetUseCase(event.body);
      emit(state.copyWith(isLoading: false));
      router.replace(ChangePasswordSuccessRoute());
    } on AppException catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.message,
      ));
    }
  }
}
