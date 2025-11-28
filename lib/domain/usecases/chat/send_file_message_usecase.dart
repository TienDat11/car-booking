import 'package:carbooking/data/request/chat/file_message_request.dart';
import 'package:carbooking/domain/repositories/chat_socket_repository.dart';

class SendFileMessageUsecase {
  final ChatSocketRepository repo;

  SendFileMessageUsecase(this.repo);

  Future<void> call(FileMessageRequest fileMsg) =>
      repo.addFileMessage(fileMsg);
}
