import 'package:carbooking/domain/repositories/trip_repository.dart';

class SetChatRoomIdUsecase {
  final TripRepository _tripRepository;

  SetChatRoomIdUsecase(this._tripRepository);

  Future<String> call(String tripId, String roomId) {
    return _tripRepository.setChatRoomId(tripId, roomId);
  }
}
