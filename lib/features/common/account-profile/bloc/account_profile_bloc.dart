import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/data/request/update_auto_renewal_body.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/entities/common/check_renew_status_entity.dart';
import 'package:carbooking/domain/usecases/subscription/auto_renewal_subscription_usecase.dart';
import 'package:carbooking/domain/usecases/subscription/check_renew_status_usecase.dart';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:carbooking/domain/usecases/user/get_account-profile_usecase.dart';
import 'package:get_it/get_it.dart';

part 'account_profile_event.dart';
part 'account_profile_state.dart';
part 'account_profile_bloc.freezed.dart';

class AccountProfileBloc
    extends BaseBloc<AccountProfileEvent, AccountProfileState> {
  final GetAccountProfileUsecase getAccountProfileUsecase;
  final AutoRenewalSubscriptionUsecase autoRenewalSubscriptionUsecase;
  final CheckRenewStatusUsecase checkRenewStatusUsecase;

  AccountProfileBloc({
    GetAccountProfileUsecase? getAccountProfileUsecase,
    required this.autoRenewalSubscriptionUsecase,
    required this.checkRenewStatusUsecase,
  })  : getAccountProfileUsecase =
            getAccountProfileUsecase ?? GetIt.I.get<GetAccountProfileUsecase>(),
        super(const AccountProfileState()) {
    on<InitialEvent>(_onInitial);
    on<_AutoRenewalEvent>(_updateAutoRenewal);
  }

  Future<void> _onInitial(
      InitialEvent event, Emitter<AccountProfileState> emit) async {
    emit(state.copyWith(isInitialLoading: true, errorMessage: ''));
    try {
      final checkRenewStatus = await checkRenewStatusUsecase();
      final user = await getAccountProfileUsecase();
      emit(state.copyWith(
        isInitialLoading: false,
        user: user,
        checkSatus: checkRenewStatus,
      ));
    } catch (e) {
      emit(state.copyWith(
        isInitialLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _updateAutoRenewal(
      _AutoRenewalEvent event, Emitter<AccountProfileState> emit) async {
    try {
      final body = UpdateAutoRenewalBody(autoRenewal: event.isAutoRenew);
      await autoRenewalSubscriptionUsecase(event.userId, body);

      final user = await getAccountProfileUsecase();

      emit(state.copyWith(
        isInitialLoading: false,
        user: user,
      ));
    } catch (e) {
      emit(state.copyWith(
        isInitialLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }
}
