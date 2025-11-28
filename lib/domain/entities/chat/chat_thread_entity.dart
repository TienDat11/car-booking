// lib/domain/entities/chat_thread_entity.dart
import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/enums/chat_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_thread_entity.freezed.dart';

@freezed
class ChatThreadEntity with _$ChatThreadEntity {
  const factory ChatThreadEntity({
    required String id,
    required List<UserEntity> users,
    required ChatStatus status,
    required bool isDeleted,
    required DateTime createdAt,
    required DateTime updatedAt,
    required int version,
  }) = _ChatThreadEntity;
}
