import 'package:carbooking/domain/entities/auth/user_entity.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/enums/chat_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'rooms_chat_history_entity.freezed.dart';

@freezed
class RoomsChatHistoryEntity with _$RoomsChatHistoryEntity {
  const factory RoomsChatHistoryEntity({
    required String id,
    required List<UserEntity> users,
    required String status,
    required bool isDeleted,
    required String tripId,
    required DateTime createdAt,
    required DateTime updatedAt,
    LatestMessageEntity? latestMessage,
  }) = _RoomsChatHistoryEntity;
}