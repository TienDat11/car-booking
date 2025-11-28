import 'package:carbooking/domain/entities/trip/trip_id_history_entity.dart';
import 'package:carbooking/domain/repositories/chat_socket_repository.dart';
import 'package:flutter/foundation.dart';

class ObserveGetAddressUsecase {
  final ChatSocketRepository repo;
  
  ObserveGetAddressUsecase(this.repo);

  Stream<TripIdHistoryEntity?> call () {
    debugPrint('[ObserveMessageComing] Subscribing to roomAddress\$()');
    return repo.roomAddress$();
  }
}