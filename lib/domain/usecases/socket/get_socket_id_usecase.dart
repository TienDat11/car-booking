import 'package:carbooking/core/socket/socket_client.dart';

class GetSocketIdUsecase {
  final SocketClient socket;
  GetSocketIdUsecase(this.socket);
  String call() => socket.getSocketId;
}