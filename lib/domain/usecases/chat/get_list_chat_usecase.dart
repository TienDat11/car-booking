import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/repositories/chat_repository.dart';
import 'package:flutter/foundation.dart';

class GetListChatUsecase {
  final ChatRepository chatRepository;

  GetListChatUsecase({required this.chatRepository});

  Future<List<LatestMessageEntity>> call({
    required int limit,
    required int offset,
    required String roomId,
    required String sortBy,
    required String sortOrder,
  }) {
    return chatRepository.getListChat(
      limit: limit,
      offset: offset,
      roomId: roomId,
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
  }
}
