import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/domain/usecases/storage/storage_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'welcome_event.dart';
part 'welcome_state.dart';
part 'welcome_bloc.freezed.dart';

class WelcomeBloc extends BaseBloc<WelcomeEvent, WelcomeState> {
  final GetAccessTokenUseCase accessTokenUseCase;
  final AppRouter router;

  WelcomeBloc({
    required this.router,
    required this.accessTokenUseCase,
  }) : super(WelcomeState()) {
    on<_InitialEvent>(_onInitial);
  }

  FutureOr<void> _onInitial(
      _InitialEvent event, Emitter<WelcomeState> emit) async {
    try {
      final accessToken = await accessTokenUseCase();

      print(accessToken);
      // Kiểm tra token và điều hướng nếu có
      if (accessToken != null && accessToken.isNotEmpty) {
        // Nếu token tồn tại, chuyển hướng đến màn hình chính
        router.replaceAll([MainRoute()]);
      } else {
        // Nếu không có token, giữ lại màn hình chào mừng
        // Không cần phải điều hướng tới màn hình login vì bạn đã ở trên WelcomeScreen.
      }
    } catch (e) {
      // Xử lý lỗi nếu có
      emit(state.copyWith(
          errorMessage: 'Lỗi không xác định vui lòng khởi động lại ứng dụng!'));
    }
  }
}
