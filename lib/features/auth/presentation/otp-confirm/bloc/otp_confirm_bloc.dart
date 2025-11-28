import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/data/request/auth/forgot_password_verify_body.dart';
import 'package:carbooking/domain/usecases/auth/auth_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'otp_confirm_event.dart';
part 'otp_confirm_state.dart';
part 'otp_confirm_bloc.freezed.dart';

class OtpConfirmBloc extends BaseBloc<OtpConfirmEvent, OtpConfirmState> {
  final ForgotPasswordVerifyUseCase forgotPasswordVerifyUseCase;
  final AppRouter router;
  OtpConfirmBloc(
      {required this.forgotPasswordVerifyUseCase, required this.router})
      : super(const OtpConfirmState()) {
    on<_InitialEvent>(_onInitial);
    on<_SubmitVerifyOtpEvent>(_onSubmitVerifyOtp);
  }

  void _onInitial(_InitialEvent event, Emitter<OtpConfirmState> emit) {}

  Future<void> _onSubmitVerifyOtp(
    _SubmitVerifyOtpEvent event,
    Emitter<OtpConfirmState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: ''));

    try {
      final phoneNumber = await forgotPasswordVerifyUseCase(event.body);

      emit(state.copyWith(isLoading: false));

      if (event.body.otp.isNullOrEmpty && phoneNumber.isNullOrEmpty) return;

      router.push(
        ResetPasswordRoute(
          phoneNumber: phoneNumber,
          otp: event.body.otp,
        ),
      );
    } on AppException catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.message,
      ));
    }
  }
}
