import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/routes/app_router.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/common/check_renew_status_entity.dart';
import 'package:carbooking/domain/usecases/auth/logout_usecase.dart';
import 'package:carbooking/domain/usecases/chat/get_list_chat_rooms_usecase.dart';
import 'package:carbooking/domain/usecases/chat/observe_message_coming.dart';
import 'package:carbooking/domain/usecases/subscription/check_renew_status_usecase.dart';
import 'package:carbooking/domain/usecases/user/get_account-profile_usecase.dart';
import 'package:carbooking/domain/usecases/user/update_is_online_user_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_event.dart';
part 'account_state.dart';
part 'account_bloc.freezed.dart';

class AccountBloc extends BaseBloc<AccountEvent, AccountState> {
  final LogoutUsecase logoutUsecase;
  final GetAccountProfileUsecase getAccountProfileUsecase;
  final AppRouter router;
  final ObserveMessageComing observeMessageComing;
  final CheckRenewStatusUsecase checkRenewStatusUsecase;
  final UpdateIsOnlineUserUsecase updateIsOnlineUserUsecase;
  final GetListChatRoomsUsecase getListChatRoomsUsecase;

  StreamSubscription? _receivedMessage;
  AccountBloc(
      {required this.logoutUsecase,
      required this.observeMessageComing,
      required this.getAccountProfileUsecase,
      required this.router,
      required this.checkRenewStatusUsecase,
      required this.updateIsOnlineUserUsecase,
      required this.getListChatRoomsUsecase})
      : super(AccountState()) {
    on<_InitialEvent>(_onInitialEvent);
    on<_LogoutEvent>(_onLogout);
    on<_ReceivedMessageEvent>(_onReceivedMessage);
  }

  Future<void> _onInitialEvent(
      _InitialEvent event, Emitter<AccountState> emit) async {
    emit(state.copyWith(isInitialLoading: true));
    try {
      final checkStatus = await checkRenewStatusUsecase();
      final user = await getAccountProfileUsecase();
      final chatRooms = await getListChatRoomsUsecase(limit: 2, offset: 0);
      print(user);

      // Socket đã được connect khi login, chỉ cần listen messages
      _receivedMessage = observeMessageComing().listen((socketMessage) {
        if (socketMessage == null) return;
        add(AccountEvent.receivedMessage(socketMessage));
      });
      final computed = chatRooms.any((room) {
        final msg = room.latestMessage;
        if (msg == null) return false;
        if (msg.sender.id == user.id) return false;
        if (msg.readBy.isEmpty) return false;
        final hasRead = msg.readBy.any((r) => r.id == user.id);
        return !hasRead;
      });

      emit(state.copyWith(
        user: user,
        checkRenewStatus: checkStatus,
        hasUnreadMessage: computed,
        chatRooms: chatRooms,
      ));
    } catch (e) {
      emit(state.copyWith(
        isInitialLoading: false,
        errorMessage: 'Lỗi không xác định, vui lòng thử lại sau!',
      ));
    }
  }

  Future<void> _onReceivedMessage(
    _ReceivedMessageEvent event,
    Emitter<AccountState> emit,
  ) async {
    final latestMsg = event.msg;
    final currentUserId = state.user?.id;

    final isUnread = latestMsg.sender.id != currentUserId &&
        !latestMsg.readBy.any((r) => r.id == currentUserId);

    if (isUnread) {
      emit(state.copyWith(hasUnreadMessage: true));
    }
  }

  Future<void> _onLogout(_LogoutEvent event, Emitter<AccountState> emit) async {
    emit(state.copyWith(isLoading: true));
    try {
      if (state.user?.id != null && state.user?.userType == 'driver') {
        await updateIsOnlineUserUsecase(false, state.user!.id);
      }

      await logoutUsecase();

      router.replaceAll([WelcomeRoute()]);
      emit(state.copyWith(isLoading: false));
      print('Đăng xuất thành công');
    } catch (e) {
      emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Lỗi không xác định, vui lòng thử lại sau!'));
    }
  }

  StreamSubscription<LatestMessageEntity?> receivedMessage() {
    return _receivedMessage = observeMessageComing().listen((socketMessage) {
      if (socketMessage == null) return;

      final latestMsg = socketMessage;

      add(AccountEvent.receivedMessage(latestMsg));
    });
  }

  @override
  Future<void> close() async {
    await _receivedMessage?.cancel();
    return super.close();
  }
}
