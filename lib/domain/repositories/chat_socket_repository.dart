import 'package:carbooking/data/request/chat/file_message_request.dart';
import 'package:carbooking/data/request/chat/create_chat_thread_request.dart';
import 'package:carbooking/data/request/chat/join_room_request.dart';
import 'package:carbooking/data/request/chat/leave_room_request.dart';
import 'package:carbooking/data/request/chat/message_request_body.dart';
import 'package:carbooking/data/request/chat/paginate_rooms_request.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/chat/socket_message_entity.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/entities/trip/trip_id_history_entity.dart';

abstract class ChatSocketRepository {
  // emits
  Future<void> createRoom(CreateChatThreadRequest request);
  Future<void> joinRoom(JoinRoomRequest request);
  Future<void> leaveRoom(LeaveRoomRequest request);
  Future<void> paginateRooms(PaginateRoomsRequest request);
  Future<void> addMessage(MessageRequestBody request);
  Future<void> addFileMessage(FileMessageRequest request);

  // streams / incoming
  // Stream<List<ChatRoom>> rooms$();
  Stream<RoomsChatHistoryEntity> newRoom$();
  Stream<TripIdHistoryEntity> roomAddress$();
  Stream<List<LatestMessageEntity>> messages$(); // toàn bộ messages push về
  Stream<LatestMessageEntity> messageAdded$(); // message mới
  Stream<void> outMessages$(); // phản hồi sau leave room
  Stream<List<String>> onlineUsers$(); // online list (tùy backend)
}
