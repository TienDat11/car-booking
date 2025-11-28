
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/repositories/chat_socket_repository.dart';
import 'package:flutter/foundation.dart';

class ObserveRoomAddressUsecase {
  final ChatSocketRepository repo;

  ObserveRoomAddressUsecase(this.repo);

  Stream<RoomsChatHistoryEntity> call() {
    debugPrint('[ObserveMessageComing] Subscribing to messageAdded\$()');
    return repo.newRoom$();
  }
}
