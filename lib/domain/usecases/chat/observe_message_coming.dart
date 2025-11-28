import 'package:carbooking/domain/entities/chat/socket_message_entity.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/repositories/chat_socket_repository.dart';
import 'package:flutter/foundation.dart';

class ObserveMessageComing {
  final ChatSocketRepository repo;
  
  ObserveMessageComing(this.repo);

  Stream<LatestMessageEntity?> call () {
    debugPrint('[ObserveMessageComing] Subscribing to messageAdded\$()');
    return repo.messageAdded$().map((event) {
      debugPrint('[ObserveMessageComing] received: $event');
      return event;
    });
  }
}