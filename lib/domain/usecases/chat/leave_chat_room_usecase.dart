import 'package:carbooking/data/request/chat/join_room_request.dart';
import 'package:carbooking/data/request/chat/leave_room_request.dart';
import '../../repositories/chat_socket_repository.dart';

class LeaveChatRoomUsecase {
  final ChatSocketRepository repo;

  LeaveChatRoomUsecase(this.repo);

  Future<void> call(LeaveRoomRequest rq) => repo.leaveRoom(rq);
}