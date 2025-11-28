import 'package:carbooking/domain/entities/chat/socket_message_entity.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/repositories/chat_socket_repository.dart';
import 'package:flutter/foundation.dart';

class SocketAllMessagesUsecase {
  final ChatSocketRepository repo;
  
  SocketAllMessagesUsecase(this.repo);

  Stream<List<LatestMessageEntity?>> call () {
    debugPrint('[SocketAllMessagesUse] Subscribing to messages\$()');
    return repo.messages$().map((event) {
      debugPrint('[SocketAllMessagesUse] received: $event');
      return event;
    });
  }
}