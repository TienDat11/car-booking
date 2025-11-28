import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/domain/entities/chat/socket_message_entity.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/repositories/chat_socket_repository.dart';
import 'package:flutter/foundation.dart';

class ObserveNewRoomUsecase {
  final ChatSocketRepository repo;

  ObserveNewRoomUsecase(this.repo);

  Stream<RoomsChatHistoryEntity?> call() {
    debugPrint('[ObserveNewRoomUsecase] Subscribing to ObserveNewRoomUsecase\$()');
    return repo.newRoom$().map((event) {
      debugPrint('[ObserveNewRoomUsecase] received: $event');
      return event;
    });
  }
}
