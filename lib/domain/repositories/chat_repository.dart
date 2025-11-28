import 'package:carbooking/data/request/chat/file_message_request.dart';
import 'package:carbooking/data/request/chat/create_chat_thread_request.dart';
import 'package:carbooking/domain/entities/chat/chat_thread_entity.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/chat/upload_file_entity.dart';

abstract class ChatRepository {
  Future<ChatThreadEntity> createChatThread(CreateChatThreadRequest request);
  Future<List<RoomsChatHistoryEntity>> getListChatRooms(
      {required int limit, required int offset});
  Future<List<LatestMessageEntity>> getListChat({
    required int limit,
    required int offset,
    required String roomId,
    required String sortBy,
    required String sortOrder,
  });
  Future<UploadFileEntity> uploadFile({
    required FileMessageRequest body
  });
}
