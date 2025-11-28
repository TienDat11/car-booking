import 'package:carbooking/data/request/chat/message_request_body.dart';
import '../../repositories/chat_socket_repository.dart';

class SendMessageUsecase {
  final ChatSocketRepository repo;

  SendMessageUsecase(this.repo);

  Future<void> call(MessageRequestBody msg) => repo.addMessage(msg);
}
