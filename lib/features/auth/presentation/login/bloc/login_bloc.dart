import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/data/request/auth/login_body.dart';
import 'package:carbooking/domain/entities/auth/auth_tokens_entity.dart';
import 'package:carbooking/domain/usecases/auth/auth_usecase.dart';
import 'package:carbooking/domain/usecases/contact-zalo/contact_zalo_usecase.dart';
import 'package:carbooking/domain/usecases/firebase/get_device_token_usecase.dart';
import 'package:carbooking/core/socket/socket_manager.dart';

// Package imports:
import 'package:bloc/bloc.dart';
import 'package:carbooking/domain/usecases/storage/storage_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:url_launcher/url_launcher_string.dart';

part 'login_event.dart';
part 'login_state.dart';
part 'login_bloc.freezed.dart';

class LoginBloc extends BaseBloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;
  final GetDeviceTokenUsecase getDeviceTokenUsecase;
  final SetAccessTokenUseCase setAccessTokenUseCase;
  final SetRefreshTokenUseCase setRefreshTokenUseCase;
  final ContactZaloUsecase contactZaloUsecase;
  final AppRouter router;

  LoginBloc({
    required this.loginUseCase,
    required this.getDeviceTokenUsecase,
    required this.setAccessTokenUseCase,
    required this.setRefreshTokenUseCase,
    required this.contactZaloUsecase,
    required this.router,
  }) : super(const LoginState()) {
    on<_InitialEvent>(_onInitial);
    on<_LoginRequestEvent>(_onLoginRequest);
    on<_ContactZaloEvent>(_onContactZalo);
  }

  void _onInitial(_InitialEvent event, Emitter<LoginState> emit) {
    emit(state.copyWith(
      isLoading: false,
      errorMessage: '',
      success: false,
    ));
  }

  Future<void> _onLoginRequest(
    _LoginRequestEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: '', success: false));

    try {
      // Lấy deviceId
      final deviceId = await getDeviceTokenUsecase();
      // Gán deviceId vào request
      final updatedRequest = event.loginRequest.copyWith(deviceId: deviceId);

      // Gọi usecase login
      final tokens = await loginUseCase(updatedRequest);

      // Lưu token
      setAccessTokenUseCase(tokens.accessToken);
      setRefreshTokenUseCase(tokens.refreshToken);

      // Emit success để UI xử lý navigation
      emit(state.copyWith(isLoading: false, success: true));
    } on AppException catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.message,
        success: false,
      ));
    }
  }

  Future<String?> _onContactZalo(
    _ContactZaloEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: ''));

    try {
      final contactInfo = await contactZaloUsecase();
      final zaloLink = contactInfo.zaloLink;

      emit(state.copyWith(isLoading: false));

      if (zaloLink.isEmpty) {
        return 'Không có thông tin Zalo';
      }

      if (!await canLaunchUrlString(zaloLink)) {
        return 'Không thể mở Zalo';
      }

      await launchUrlString(zaloLink, mode: LaunchMode.externalApplication);
      return null; // Thành công, không có lỗi
    } on AppException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.message));
      return e.message;
    }
  }
}
