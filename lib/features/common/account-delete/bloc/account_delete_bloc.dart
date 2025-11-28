import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/domain/repositories/user_repository.dart';
import 'package:carbooking/domain/usecases/storage/clear_storage_usecase.dart';
import 'package:carbooking/domain/usecases/user/delete_account_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_delete_event.dart';
part 'account_delete_state.dart';
part 'account_delete_bloc.freezed.dart';

class AccountDeleteBloc
    extends BaseBloc<AccountDeleteEvent, AccountDeleteState> {
  final DeleteAccountUsecase deleteAccountUsecase;
  final ClearStorageUsecase clearStorageUsecase;
  final AppRouter router;

  AccountDeleteBloc(
      {required this.deleteAccountUsecase,
      required this.clearStorageUsecase,
      required this.router})
      : super(const AccountDeleteState()) {
    on<_DeleteRequested>(_onDeleteRequested);
  }

  Future<void> _onDeleteRequested(
    _DeleteRequested event,
    Emitter<AccountDeleteState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    try {
      await deleteAccountUsecase();
      clearStorageUsecase();
      router.replace((AccountDeleteSuccessRoute()));
      emit(state.copyWith(isLoading: false));
    } on AppException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.message));
    }
  }
}
