import 'dart:async';
import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:carbooking/core/base/base_bloc.dart';
import 'package:carbooking/core/base/base_event.dart';
import 'package:carbooking/core/base/base_state.dart';
import 'package:carbooking/data/request/chat/join_room_request.dart';
import 'package:carbooking/domain/entities/chat/socket_message_entity.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/chat/socket_message_mapper.dart';
import 'package:carbooking/domain/usecases/chat/get_list_chat_rooms_usecase.dart';
import 'package:carbooking/domain/usecases/chat/join_room_usecase.dart';
import 'package:carbooking/domain/usecases/chat/observe_message_coming.dart';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_list_event.dart';
part 'chat_list_state.dart';
part 'chat_list_bloc.freezed.dart';

class ChatListBloc extends BaseBloc<ChatListEvent, ChatListState> {
  final ObserveMessageComing observeMessageComing;
  final GetListChatRoomsUsecase getListChatRoomsUsecase;

  StreamSubscription? _receivedMessageComing;

  ChatListBloc({
    required this.observeMessageComing,
    required this.getListChatRoomsUsecase,
  }) : super(ChatListState()) {
    on<_InitialEvent>(_onInitialEvent);
    on<_MessageReceivedEvent>(_onMessageReceivedEvent);
    // on<_RefreshEvent>(_onRefreshEvent);
  }

  Future<void> _onInitialEvent(
      _InitialEvent event, Emitter<ChatListState> emit) async {
    emit(state.copyWith(isLoading: true));

    _listenMessages();

    final rooms = await getListChatRoomsUsecase(limit: 0, offset: 0);

    emit(state.copyWith(
      chatRooms: rooms,
      isLoading: false,
      hasMore: false,
    ));
  }

  // Future<void> _onRefreshEvent(
  //     _RefreshEvent event, Emitter<ChatListState> emit) async {
  //   emit(state.copyWith(isLoading: true));

  //   final rooms = await getListChatRoomsUsecase(limit: 0, offset: 0);

  //   emit(state.copyWith(
  //     chatRooms: rooms,
  //     isLoading: false,
  //     hasMore: false,
  //   ));
  // }

  Future<void> _onMessageReceivedEvent(
      _MessageReceivedEvent event, Emitter<ChatListState> emit) async {
    final message = event.message;

    final updatedRooms = List<RoomsChatHistoryEntity>.from(state.chatRooms);
    final index = updatedRooms.indexWhere((room) => room.id == message.chat);

    if (index != -1) {
      final updatedRoom = updatedRooms[index].copyWith(latestMessage: message);
      updatedRooms.removeAt(index);
      updatedRooms.insert(0, updatedRoom);
    } else {
      updatedRooms.insert(
        0,
        RoomsChatHistoryEntity(
          id: message.chat,
          latestMessage: message,
          users: [],
          status: '',
          isDeleted: false,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          tripId: '',
        ),
      );
    }

    emit(state.copyWith(chatRooms: updatedRooms));
  }

  StreamSubscription<LatestMessageEntity?> _listenMessages() {
    return _receivedMessageComing =
        observeMessageComing().listen((socketMessage) {
      if (socketMessage == null) return;
      add(ChatListEvent.messageReceived(socketMessage));
    });
  }

  @override
  Future<void> close() async {
    await _receivedMessageComing?.cancel();
    return super.close();
  }
}
