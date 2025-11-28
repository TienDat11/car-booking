import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/error/app_exception.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/data/request/chat/create_chat_thread_request.dart';
import 'package:carbooking/domain/entities/chat/chat_thread_entity.dart';
import 'package:carbooking/domain/repositories/chat_repository.dart';
import 'package:carbooking/domain/repositories/chat_socket_repository.dart';
import 'package:carbooking/domain/repositories/storage_repository.dart';

class CreateChatUsecase {
  final ChatSocketRepository repo;

  CreateChatUsecase(this.repo);

  Future<void> call(CreateChatThreadRequest request) {
    return repo.createRoom(request);
  }
}
