import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/domain/entities/wallet/wallet_history_entity.dart';
import 'package:carbooking/domain/enums/wallet_transaction_type.dart';
import 'package:carbooking/domain/usecases/wallet/get_wallet_history_detail_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/get_wallet_info_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ride_point_detail_event.dart';
part 'ride_point_detail_state.dart';
part 'ride_point_detail_bloc.freezed.dart';

class RidePointDetailBloc
    extends BaseBloc<RidePointDetailEvent, RidePointDetailState> {
  final GetWalletInfoUsecase getWalletInfoUsecase;
  final GetWalletHistoryDetailUsecase getWalletHistoryDetailUsecase;
  RidePointDetailBloc(this.getWalletHistoryDetailUsecase, this.getWalletInfoUsecase)
      : super(RidePointDetailState()) {
    on<_Initial>(_onInitial);
  }
  Future<void> _onInitial(
      _Initial event, Emitter<RidePointDetailState> emit) async {
    try {
      emit(state.copyWith(isLoading: true));
      final walletInfo = await getWalletInfoUsecase();
      final currentUserId = walletInfo.userId;
      final data = await getWalletHistoryDetailUsecase(event.transactionId);
      final mapped =
          WalletTransactionMapper.mapWithCurrentUser(data, currentUserId);

      emit(state.copyWith(
        isLoading: false,
        walletHistoryDetail: mapped,
      ));
    } on AppException catch (e) {
      emit(state.copyWith(errorMessage: e.message, isLoading: false));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString(), isLoading: false));
    }
  }
}
