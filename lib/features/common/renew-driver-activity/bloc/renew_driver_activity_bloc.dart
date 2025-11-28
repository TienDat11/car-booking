// Dart imports:
import 'dart:async';

// Package imports:
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/data/request/renew_activity_body.dart';
import 'package:carbooking/domain/entities/common/package_subscription_entity.dart';
import 'package:carbooking/domain/entities/wallet/wallet_entity.dart';
import 'package:carbooking/domain/enums/subscription_type.dart';
import 'package:carbooking/domain/usecases/subscription/get_subscription_prices_usecase.dart';
import 'package:carbooking/domain/usecases/subscription/renew_activity_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/get_wallet_info_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';

part 'renew_driver_activity_event.dart';
part 'renew_driver_activity_state.dart';
part 'renew_driver_activity_bloc.freezed.dart';

class RenewDriverActivityBloc
    extends BaseBloc<RenewDriverActivityEvent, RenewDriverActivityState> {
  final RenewActivityUsecase renewActivityUsecase;
  final GetWalletInfoUsecase getWalletInfoUsecase;
  final GetSubscriptionPricesUsecase getSubscriptionPricesUsecase;
  final AppRouter router;

  RenewDriverActivityBloc({
    required this.renewActivityUsecase,
    required this.getSubscriptionPricesUsecase,
    required this.router,
    required this.getWalletInfoUsecase,
  }) : super(RenewDriverActivityState()) {
    on<InitialEvent>(_onInitial);
    on<SelectPackageEvent>(onSelectPackage);
    on<ToggleAutoRenewEvent>(onToggleAutoRenew);
    on<OnRenewActivityEvent>(onRenewActivity);
  }

  Future<void> _onInitial(
      InitialEvent event, Emitter<RenewDriverActivityState> emit) async {
    emit(state.copyWith(isLoading: true, isInitialLoading: true));
    try {
      final wallet = await getWalletInfoUsecase();
      final subscriptionPrice = await getSubscriptionPricesUsecase();

      emit(state.copyWith(
        isLoading: false,
        isInitialLoading: false,
        wallet: wallet,
        subscriptionPrice: subscriptionPrice,
      ));
    } on AppException catch (e) {
      emit(state.copyWith(
        isInitialLoading: false,
        isLoading: false,
        errorMessage: e.message,
      ));
    }
  }

  FutureOr<void> onToggleAutoRenew(
      ToggleAutoRenewEvent event, Emitter<RenewDriverActivityState> emit) {
    emit(state.copyWith(isAutoRenew: !state.isAutoRenew));
  }

  FutureOr<void> onSelectPackage(
      SelectPackageEvent event, Emitter<RenewDriverActivityState> emit) {
    emit(state.copyWith(selectedPackageIndex: event.index));
  }

  FutureOr<void> onRenewActivity(
    OnRenewActivityEvent event,
    Emitter<RenewDriverActivityState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: ''));
    try {
      final result = await renewActivityUsecase(event.body);

      // result.subscriptionType là enum => không cần fromValue()
      final type = result.subscriptionType;
      final packageTitle = type.title;

      emit(state.copyWith(isLoading: false));

      router.push(
        RenewDriverActivitySuccessRoute(
          subscriptionType: type.name,
          packageTitle: packageTitle,
          period: result.subscriptionEndDate.toIso8601String(),
          point: result.point,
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
