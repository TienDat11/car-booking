import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/domain/usecases/user/get_username_by_phone_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ride_point_transfer_event.dart';
part 'ride_point_transfer_state.dart';
part 'ride_point_transfer_bloc.freezed.dart';

class RidePointTransferBloc
    extends BaseBloc<RidePointTransferEvent, RidePointTransferState> {
  final GetUsernameByPhoneUsecase getUsernameByPhoneUsecase;

  RidePointTransferBloc({required this.getUsernameByPhoneUsecase})
      : super(const RidePointTransferState()) {
    on<Initial>(_onInitial);
    on<_onFindUsernameEvent>(_onPhoneChanged); // 👈 thêm event mới
  }

  Future<void> _onInitial(
      Initial event, Emitter<RidePointTransferState> emit) async {
    emit(state.copyWith(isInitialLoading: false));
  }

  Future<void> _onPhoneChanged(
    _onFindUsernameEvent event,
    Emitter<RidePointTransferState> emit,
  ) async {
    final phone = event.phone.trim();

    // Nếu chưa đủ 10 số → reset kết quả
    if (phone.length < 10) {
      emit(state.copyWith(
        receiverName: '',
        phoneInput: phone,
        errorMessage: '',
        isFindingUsername: false,
      ));
      return;
    }

    // Bắt đầu tìm tên
    emit(state.copyWith(
      isFindingUsername: true,
      receiverName: '',
      errorMessage: '',
      phoneInput: phone,
    ));

    try {
      final result = await getUsernameByPhoneUsecase(phone);
      print('[BLOC] ✅ Receiver found: $result');

      if (result.isEmpty) {
        emit(state.copyWith(
          isFindingUsername: false,
          errorMessage: 'Không tìm thấy người nhận',
        ));
      } else {
        emit(state.copyWith(
          isFindingUsername: false,
          receiverName: result,
          errorMessage: '',
        ));
      }
    } on AppException catch (e) {
      print('[BLOC] ⚠️ Exception: ${e.message}');
      emit(state.copyWith(
        isFindingUsername: false,
        errorMessage: 'Không tìm thấy người nhận',
      ));
    } catch (e) {
      print('[BLOC] ❌ Error: $e');
      emit(state.copyWith(
        isFindingUsername: false,
        errorMessage: '',
      ));
    }
  }
}
