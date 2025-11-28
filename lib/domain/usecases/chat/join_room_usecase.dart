import 'package:carbooking/data/request/chat/join_room_request.dart';
import '../../repositories/chat_socket_repository.dart';

class JoinRoomUsecase {
  final ChatSocketRepository repo;

  JoinRoomUsecase(this.repo);

  Future<void> call(JoinRoomRequest rq) => repo.joinRoom(rq);
}