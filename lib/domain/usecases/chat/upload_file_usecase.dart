import 'package:carbooking/data/request/chat/file_message_request.dart';
import 'package:carbooking/domain/entities/chat/upload_file_entity.dart';
import 'package:carbooking/domain/repositories/chat_repository.dart';

class UploadFileUsecase {
  final ChatRepository chatRepository;

  UploadFileUsecase({required this.chatRepository});

  Future<UploadFileEntity> call(FileMessageRequest rq) {
    return chatRepository.uploadFile(body: rq);
  }
}