// Package imports:
import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/domain/entities/wallet/transaction_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_history_entity.dart';
import 'package:carbooking/domain/enums/wallet_transaction_type.dart';
import 'package:carbooking/domain/usecases/notification/notification_on_reload_data.dart';
import 'package:carbooking/domain/usecases/wallet/get_wallet_history_usecase.dart';

import 'package:carbooking/domain/usecases/wallet/deposit_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/get_wallet_info_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/transfer_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/with_draw_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';

part 'ride_point_event.dart';
part 'ride_point_state.dart';
part 'ride_point_bloc.freezed.dart';

class RidePointBloc extends BaseBloc<RidePointEvent, RidePointState> {
  final GetWalletInfoUsecase getWalletInfoUsecase;
  final GetWalletHistoryUsecase getWalletHistoryUsecase;
  final OnReloadDataUsecase onReloadDataUsecase;

  static const int _firstLimit = 5;
  static const int _moreLimit = 8;

  StreamSubscription? _onReloadDataSub;

  RidePointBloc(
    this.getWalletInfoUsecase,
    this.getWalletHistoryUsecase,
    this.onReloadDataUsecase,
  ) : super(const RidePointState()) {
    on<Initial>(_initial);
    on<OnTapLoadMore>(_onTapLoadMore);
  }

  Future<void> _initial(
    Initial event,
    Emitter<RidePointState> emit,
  ) async {
    emit(state.copyWith(
      isInitialLoading: true,
      isLoading: true,
      errorMessage: '',
    ));

    try {
      _onReloadDataSub?.cancel();
      _onReloadDataSub = onReloadDataUsecase().listen((isReload) {
        add(RidePointEvent.initial());
      });
      final wallet = await getWalletInfoUsecase();

      final walletHistory = await getWalletHistoryUsecase(
        limit: _firstLimit + 1,
        offset: 0,
      );

      final updatedWalletHistory =
          WalletTransactionMapper.mapListWithCurrentUser(
        walletHistory,
        wallet.userId,
      );

      emit(state.copyWith(
        isInitialLoading: false,
        isLoading: false,
        wallet: wallet,
        currentUserId: wallet.userId,
        walletHistory: updatedWalletHistory.take(_firstLimit).toList(),
        hasMore: walletHistory.length > _firstLimit,
      ));
    } on AppException catch (e) {
      emit(state.copyWith(
        isInitialLoading: false,
        isLoading: false,
        errorMessage: e.message,
      ));
    }
  }

  Future<void> _onTapLoadMore(
    OnTapLoadMore event,
    Emitter<RidePointState> emit,
  ) async {
    if (state.isMoreLoading || !state.hasMore || state.wallet == null) return;

    emit(state.copyWith(isMoreLoading: true, errorMessage: ''));

    try {
      final nextHistory = await getWalletHistoryUsecase(
        limit: _moreLimit + 1,
        offset: state.walletHistory.length,
      );

      final updatedNext = WalletTransactionMapper.mapListWithCurrentUser(
        nextHistory,
        state.wallet!.userId,
      );

      final itemsToAdd = updatedNext.take(_moreLimit).toList();

      final all = List<WalletHistoryEntity>.from(state.walletHistory)
        ..addAll(itemsToAdd);

      emit(state.copyWith(
        walletHistory: all,
        isMoreLoading: false,
        hasMore: nextHistory.length > _moreLimit,
      ));
    } on AppException catch (e) {
      emit(state.copyWith(
        isMoreLoading: false,
        errorMessage: e.message,
      ));
    }
  }

  // List<WalletHistoryEntity> _mapHistoryWithCurrentUser(
  //   List<WalletHistoryEntity> history,
  //   String currentUserId,
  // ) {
  //   return history.map((item) {
  //     if (item.type == WalletTransactionType.TRANSFER) {
  //       final userAcceptId = item.transactionId.userAcceptData.userId;
  //       final userRequestId = item.transactionId.userRequestData.userId;
  //       if (userRequestId == currentUserId) {
  //         return item.copyWith(type: WalletTransactionType.TRANSFER);
  //       } else if (userAcceptId == currentUserId) {
  //         return item.copyWith(type: WalletTransactionType.RECEIVED);
  //       }
  //     } else if (item.type == WalletTransactionType.BOOKING ||
  //         item.type == WalletTransactionType.DRIVE) {
  //       final userDriverId = item.transactionId.userAcceptData.userId;
  //       final userPartnerId = item.transactionId.userRequestData.userId;
  //       if (userDriverId == currentUserId) {
  //         return item.copyWith(type: WalletTransactionType.DRIVE);
  //       } else if (userPartnerId == currentUserId) {
  //         return item.copyWith(type: WalletTransactionType.BOOKING);
  //       }
  //     }
  //     return item;
  //   }).toList();
  // }
}
