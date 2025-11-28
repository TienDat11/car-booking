import 'package:carbooking/domain/entities/chat/chat_thread_entity.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/repositories/chat_repository.dart';

class GetListChatRoomsUsecase {
  final ChatRepository chatRepository;

  GetListChatRoomsUsecase({required this.chatRepository});

  Future<List<RoomsChatHistoryEntity>> call({
    required int limit,
    required int offset,
  }) {
    return chatRepository.getListChatRooms(
      limit: limit,
      offset: offset,
    );
  }
}
