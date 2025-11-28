import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/data/request/auth/forgot_password_request_body.dart';
import 'package:carbooking/domain/usecases/auth/auth_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'forgot_password_event.dart';
part 'forgot_password_state.dart';
part 'forgot_password_bloc.freezed.dart';

class ForgotPasswordBloc
    extends BaseBloc<ForgotPasswordEvent, ForgotPasswordState> {
  final ForgotPasswordRequestUseCase forgotPasswordRequestUseCase;
  final AppRouter router;

  ForgotPasswordBloc(
      {required this.forgotPasswordRequestUseCase, required this.router})
      : super(const ForgotPasswordState()) {
    on<_InitialEvent>(_onInitial);
    on<_ForgotPasswordRequested>(_onForgotPasswordRequested);
  }

  void _onInitial(_InitialEvent event, Emitter<ForgotPasswordState> emit) {
    emit(const ForgotPasswordState());
  }

  void _onForgotPasswordRequested(
    _ForgotPasswordRequested event,
    Emitter<ForgotPasswordState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      await forgotPasswordRequestUseCase(event.request);
      emit(state.copyWith(isLoading: false));

      router.push(OtpConfirmRoute(phoneNumber: event.request.phone));
    } on AppException catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.message,
      ));
    }
  }
}
