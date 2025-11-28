import 'package:carbooking/core/socket/socket_client.dart';
import 'package:carbooking/core/error/app_exception.dart';

class ObserveSocketErrors {
  final SocketClient socket;
  ObserveSocketErrors(this.socket);
  Stream<AppException> call() => socket.error$;
}
