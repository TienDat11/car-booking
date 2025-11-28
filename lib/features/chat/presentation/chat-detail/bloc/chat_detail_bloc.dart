import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/routes/app_router.dart';
// import 'package:carbooking/core/utils/chat_session_utils.dart';
import 'package:carbooking/data/request/chat/file_message_request.dart';
import 'package:carbooking/data/request/chat/join_room_request.dart';
import 'package:carbooking/data/request/chat/leave_room_request.dart';
import 'package:carbooking/data/request/chat/message_request_body.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/chat/sender_readby_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_id_history_entity.dart';
import 'package:carbooking/domain/enums/message_type.dart';
import 'package:carbooking/domain/usecases/chat/get_list_chat_usecase.dart';
import 'package:carbooking/domain/usecases/chat/join_room_usecase.dart';
import 'package:carbooking/domain/usecases/chat/leave_chat_room_usecase.dart';
import 'package:carbooking/domain/usecases/chat/observe_get_address_usecase.dart';
import 'package:carbooking/domain/usecases/chat/observe_message_coming.dart';
import 'package:carbooking/domain/usecases/chat/send_file_message_usecase.dart';
import 'package:carbooking/domain/usecases/chat/send_message_usecase.dart';
import 'package:carbooking/domain/usecases/chat/socket_all_messages_usecase.dart';
import 'package:carbooking/domain/usecases/chat/upload_file_usecase.dart';

import 'package:carbooking/domain/usecases/socket/get_socket_id_usecase.dart';
import 'package:carbooking/domain/usecases/wallet/get_wallet_info_usecase.dart';

import 'package:carbooking/features/chat/presentation/chat-list/bloc/chat_list_bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_detail_event.dart';
part 'chat_detail_state.dart';
part 'chat_detail_bloc.freezed.dart';

class ChatDetailBloc extends BaseBloc<ChatDetailEvent, ChatDetailState> {
  final GetListChatUsecase getListChatUsecase;
  final GetWalletInfoUsecase getWalletInfoUsecase;
  final JoinRoomUsecase joinRoomUsecase;
  final LeaveChatRoomUsecase leaveChatRoomUsecase;
  final ObserveMessageComing observeMessageComing;
  final SendMessageUsecase sendMessageUsecase;
  final SendFileMessageUsecase sendFileMessageUsecase;
  final UploadFileUsecase uploadFileUsecase;
  final ObserveGetAddressUsecase observeGetAddressUsecase;

  StreamSubscription? _receivedMessageComing;
  StreamSubscription? _receivedRoomAddress;

  static const int _firstLimit = 20;
  static const int _moreLimit = 10;

  final String sortBy = 'createdAt';
  final String sortOrder = 'desc';

  int _historyOffset = 0;
  bool _hasMore = true;

  ChatDetailBloc({
    required this.getListChatUsecase,
    required this.getWalletInfoUsecase,
    required this.joinRoomUsecase,
    required this.leaveChatRoomUsecase,
    required this.observeMessageComing,
    required this.sendMessageUsecase,
    required this.uploadFileUsecase,
    required this.sendFileMessageUsecase,
    required this.observeGetAddressUsecase,
  }) : super(ChatDetailState()) {
    on<_InitialEvent>(_onInitialEvent);
    on<_LoadMoreEvent>(_onLoadMore);
    on<_MessageReceivedEvent>(_onMessageReceived);
    on<_SendMessageEvent>(_onSendMessageEvent);
    on<_SendFileMessageEvent>(_onSendFileMessage);
    on<_ResetScrollFlagEvent>(onResetScrollFlag);
    on<_leaveRoomEvent>(onLeaveRoom);
    on<_ReceivedRoomAddressEvent>(_onReceiveRoomAddress);
  }

  Future<void> _onInitialEvent(
    _InitialEvent event,
    Emitter<ChatDetailState> emit,
  ) async {
    emit(state.copyWith(isInitialLoading: true, isLoading: true));
    final userInfo = await getWalletInfoUsecase();
    final request = JoinRoomRequest(roomId: event.roomId);

    await joinRoomUsecase(request);
    _roomAddress();

    _receivedMessage(event.roomId);

    _historyOffset = 0;
    final messages = await getListChatUsecase(
      limit: _firstLimit,
      offset: _historyOffset,
      roomId: event.roomId,
      sortBy: sortBy,
      sortOrder: sortOrder,
    );

    _historyOffset += messages.length;
    _hasMore = messages.length == _firstLimit;

    emit(state.copyWith(
      isInitialLoading: false,
      isLoading: false,
      currentUserId: userInfo.userId,
      currentRoomId: event.roomId,
      receivedMessages: messages.reversed.toList(),
      errorMessage: '',
      shouldScrollToBottom: true,
    ));
  }

  Future<void> _onLoadMore(
    _LoadMoreEvent event,
    Emitter<ChatDetailState> emit,
  ) async {
    if (state.isLoading || !_hasMore) return;

    emit(state.copyWith(isLoading: true));

    final moreMessages = await getListChatUsecase(
      limit: _moreLimit,
      offset: _historyOffset,
      roomId: event.roomId,
      sortBy: sortBy,
      sortOrder: sortOrder,
    );

    _historyOffset += moreMessages.length;
    if (moreMessages.length < _moreLimit) {
      _hasMore = false;
    }

    final updatedMessages = [
      ...moreMessages.reversed,
      ...state.receivedMessages,
    ];

    await Future.delayed(const Duration(milliseconds: 500));

    emit(state.copyWith(
      isLoading: false,
      receivedMessages: updatedMessages,
    ));
  }

  Future<void> _onMessageReceived(
    _MessageReceivedEvent event,
    Emitter<ChatDetailState> emit,
  ) async {
    if (event.message.chat == state.currentRoomId) {
      emit(state.copyWith(
        receivedMessages: [...state.receivedMessages, event.message],
        shouldScrollToBottom: true,
      ));
      debugPrint(
          "[SOCKET] Message added to current room: ${event.message.content}");
    } else {
      debugPrint(
          "[SOCKET] Message received for another room: ${event.message.chat}");
    }
  }

  Future<void> _onSendMessageEvent(
    _SendMessageEvent event,
    Emitter<ChatDetailState> emit,
  ) async {
    try {
      final tempMessage = _buildMessage(
        roomId: event.roomId,
        userId: event.userId,
        type: MessageType.text,
        message: event.message,
      );

      emit(state.copyWith(
        receivedMessages: [...state.receivedMessages, tempMessage],
        shouldScrollToBottom: true,
      ));

      final request = MessageRequestBody(
        chat: event.roomId,
        content: event.message,
      );
      await sendMessageUsecase(request);
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _onSendFileMessage(
    _SendFileMessageEvent event,
    Emitter<ChatDetailState> emit,
  ) async {
    try {
      final uploadedFile = await uploadFileUsecase(
          FileMessageRequest(roomId: event.roomId, file: event.file));

      final tempMessage = _buildMessage(
          roomId: event.roomId,
          userId: event.userId,
          type: MessageType.file,
          url: uploadedFile.url);

      emit(state.copyWith(
        receivedMessages: [...state.receivedMessages, tempMessage],
        shouldScrollToBottom: true,
      ));

      final request = FileMessageRequest(
        roomId: event.roomId,
        file: uploadedFile.url,
      );

      await sendFileMessageUsecase(request);
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> onResetScrollFlag(
    _ResetScrollFlagEvent event,
    Emitter<ChatDetailState> emit,
  ) async {
    emit(state.copyWith(shouldScrollToBottom: false));
  }

  StreamSubscription<LatestMessageEntity?> _receivedMessage(String roomId) {
    return _receivedMessageComing =
        observeMessageComing().listen((socketMessage) {
      if (socketMessage == null) return;

      // if (chatSession.activeRoomId == socketMessage.chat) {
      add(ChatDetailEvent.messageReceived(socketMessage));
      // } else {
      //   // KHÔNG ở room → show notification
      //   // LocalNotificationService.show(
      //   //   title: socketMessage.sender.fullName,
      //   //   body: socketMessage.content,
      //   // );
      // }
    });
  }

  StreamSubscription<TripIdHistoryEntity?> _roomAddress() {
    return _receivedRoomAddress =
        observeGetAddressUsecase().listen((roomAddress) {
      if (roomAddress == null) return;
      add(ChatDetailEvent.receivedRoomAddress(roomAddress));
    });
  }

  void _onReceiveRoomAddress(
      _ReceivedRoomAddressEvent event, Emitter<ChatDetailState> emit) {
    emit(state.copyWith(roomAddress: event.roomAddress));
  }

  Future<void> onLeaveRoom(
    _leaveRoomEvent event,
    Emitter<ChatDetailState> emit,
  ) async {
    try {
      final request = LeaveRoomRequest(roomId: event.roomId);

      await leaveChatRoomUsecase(request);
      print('leaveRoom success $request');
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  @override
  Future<void> close() async {
    await _receivedMessageComing?.cancel();
    await _receivedRoomAddress?.cancel();

    return super.close();
  }

  LatestMessageEntity _buildMessage({
    required String roomId,
    required String userId,
    String? message,
    String? url,
    MessageType type = MessageType.text,
  }) {
    return LatestMessageEntity(
      id: '',
      chat: roomId,
      content: type == MessageType.text ? (message ?? '') : '',
      sender: SenderReadbyEntity(
        id: userId,
        phone: '',
        fullName: '',
        userType: '',
      ),
      createdAt: DateTime.now(),
      readBy: [],
      type: type.value,
      file: type == MessageType.file ? (url ?? '') : '',
      updatedAt: DateTime.now(),
    );
  }
}
