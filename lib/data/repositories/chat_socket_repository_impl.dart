import 'package:carbooking/core/socket/socket_client.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/chat/socket_message_entity.dart';
import 'package:carbooking/domain/entities/chat/chat_thread_entity.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_id_history_entity.dart';
import 'package:carbooking/data/request/chat/create_chat_thread_request.dart';
import 'package:carbooking/data/request/chat/join_room_request.dart';
import 'package:carbooking/data/request/chat/leave_room_request.dart';
import 'package:carbooking/data/request/chat/paginate_rooms_request.dart';
import 'package:carbooking/data/request/chat/message_request_body.dart';
import 'package:carbooking/data/request/chat/file_message_request.dart';
import 'package:carbooking/domain/repositories/chat_socket_repository.dart';

class ChatSocketRepositoryImpl implements ChatSocketRepository {
  final SocketClient client;

  ChatSocketRepositoryImpl(this.client);

  @override
  Future<void> createRoom(CreateChatThreadRequest request) async {
    client.chatHandler.createRoom(client, request);
  }

  @override
  Future<void> joinRoom(JoinRoomRequest request) async {
    client.chatHandler.joinRoom(client, request);
  }

  @override
  Future<void> leaveRoom(LeaveRoomRequest request) async {
    client.chatHandler.leaveRoom(client, request);
  }

  @override
  Future<void> paginateRooms(PaginateRoomsRequest request) async {
    client.chatHandler.paginateRooms(client, request);
  }

  @override
  Future<void> addMessage(MessageRequestBody request) async {
    client.chatHandler.addMessage(client, request);
  }

  @override
  Future<void> addFileMessage(FileMessageRequest request) async {
    client.chatHandler.addFileMessage(client, request);
  }

  // Streams
  @override
  Stream<RoomsChatHistoryEntity> newRoom$() => client.chatHandler.newRoom$;

  @override
  Stream<TripIdHistoryEntity> roomAddress$() => client.chatHandler.roomAddress$;

  @override
  Stream<List<Map<String, dynamic>>> rooms$() => client.chatHandler.rooms$;

  @override
  Stream<List<LatestMessageEntity>> messages$() => client.chatHandler.messages$;

  @override
  Stream<LatestMessageEntity> messageAdded$() =>
      client.chatHandler.messageAdded$;

  @override
  Stream<void> outMessages$() => client.chatHandler.outMessages$;

  @override
  Stream<List<String>> onlineUsers$() => client.chatHandler.online$;
}
