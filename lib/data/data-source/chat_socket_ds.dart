import 'dart:async';
import 'package:carbooking/core/socket/socket_client.dart';
import 'package:carbooking/core/socket/socket_event.dart';
import 'package:carbooking/core/utils/log_utils.dart';
import 'package:carbooking/data/model/booking-acitvity-history/trip_id_history_model.dart';
import 'package:carbooking/data/model/chat/latest_message_model.dart';
import 'package:carbooking/data/model/chat/rooms_chat_history_model.dart';
import 'package:carbooking/data/request/chat/create_chat_thread_request.dart';
import 'package:carbooking/data/request/chat/join_room_request.dart';
import 'package:carbooking/data/request/chat/leave_room_request.dart';
import 'package:carbooking/data/request/chat/message_request_body.dart';
import 'package:carbooking/data/request/chat/paginate_rooms_request.dart';
import 'package:carbooking/data/request/chat/file_message_request.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_id_history_entity.dart';
import 'package:flutter/foundation.dart';

class ChatSocketHandler {
  final _roomsCtrl = StreamController<List<Map<String, dynamic>>>.broadcast();
  final _messagesCtrl = StreamController<List<LatestMessageEntity>>.broadcast();
  final _messageAddedCtrl = StreamController<LatestMessageEntity>.broadcast();
  final _outMessagesCtrl = StreamController<void>.broadcast();
  final _onlineCtrl = StreamController<List<String>>.broadcast();
  final _newRoomCtrl = StreamController<RoomsChatHistoryEntity>.broadcast();
  final _roomAddressCtrl = StreamController<TripIdHistoryEntity>.broadcast();

  Stream<List<Map<String, dynamic>>> get rooms$ => _roomsCtrl.stream;
  Stream<List<LatestMessageEntity>> get messages$ => _messagesCtrl.stream;
  Stream<LatestMessageEntity> get messageAdded$ => _messageAddedCtrl.stream;
  Stream<void> get outMessages$ => _outMessagesCtrl.stream;
  Stream<List<String>> get online$ => _onlineCtrl.stream;
  Stream<RoomsChatHistoryEntity> get newRoom$ => _newRoomCtrl.stream;
  Stream<TripIdHistoryEntity> get roomAddress$ => _roomAddressCtrl.stream;

  void registerEvents(SocketClient socketClient) {
    debugPrint('[SOCKET] Registering chat events');
    socketClient.on(ChatEvents.messageAdded, (d) {
      debugPrint('[SOCKET] Received message added: $d');
      _messageAddedCtrl.add(LatestMessageModel.fromJson(d).toEntity());
      debugPrint('[SOCKET] Processed message added');
    });

    socketClient.on(ChatEvents.outMessages, (_) {
      debugPrint('[SOCKET] Received out messages event');
      _outMessagesCtrl.add(null);
    });

    socketClient.on(ChatEvents.newRoom, (d) {
      debugPrint('[SOCKET] Received new room: $d');
      _newRoomCtrl.add(RoomsChatHistoryModel.fromJson(d).toEntity());
      debugPrint('[SOCKET] Processed new room');
    });

    socketClient.on(ChatEvents.roomAddress, (d) {
      debugPrint('[SOCKET] Received room address: $d');
      _roomAddressCtrl.add(TripIdHistoryModel.fromJson(d).toEntity());
      debugPrint('[SOCKET] Processed room address');
    });

    // Nếu backend support
    // socketClient.on(ChatEvents.online, (d) {
    //   debugPrint('[SOCKET] Received online users: $d');
    //   final list = (d is List) ? List<String>.from(d) : <String>[];
    //   _onlineCtrl.add(list);
    //   debugPrint('[SOCKET] Processed online users: $list');
    // });
  }

  void createRoom(SocketClient socketClient, CreateChatThreadRequest req) {
    debugPrint('[SOCKET] Emitting createRoom with request: ${req.toJson()}');
    socketClient.emit(ChatEvents.createRoom, req.toJson());
  }

  void joinRoom(SocketClient socketClient, JoinRoomRequest req) {
    debugPrint(
        '[SOCKET] Emitting joinRoom with request: ${req.toSocketPayload()}');
    socketClient.emit(ChatEvents.joinRoom, req.toSocketPayload());
  }

  void leaveRoom(SocketClient socketClient, LeaveRoomRequest req) {
    debugPrint(
        '[SOCKET] Emitting leaveRoom with request: ${req.toSocketPayload()}');
    socketClient.emit(ChatEvents.leaveRoom, req.toSocketPayload());
  }

  void paginateRooms(SocketClient socketClient, PaginateRoomsRequest req) {
    debugPrint('[SOCKET] Emitting paginateRooms with request: ${req.toJson()}');
    socketClient.emit(ChatEvents.paginateRooms, req.toJson());
  }

  void addMessage(SocketClient socketClient, MessageRequestBody req) {
    debugPrint('[SOCKET] Emitting addMessage with request: ${req.toJson()}');
    socketClient.emit(ChatEvents.addMessage, req.toJson());
  }

  void addFileMessage(SocketClient socketClient, FileMessageRequest req) {
    debugPrint(
        '[SOCKET] Emitting addFileMessage with request: ${req.toJson()}');
    socketClient.emit(ChatEvents.addFileMessage, req.toJson());
  }

  void dispose() {
    debugPrint('[SOCKET] Disposing ChatSocketHandler');
  }
}
