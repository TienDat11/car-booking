import 'package:carbooking/domain/entities/chat/sender_readby_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'latest_message_entity.freezed.dart';


@freezed
class LatestMessageEntity with _$LatestMessageEntity {
  const factory LatestMessageEntity({
    required String id,
    required String content,
    required SenderReadbyEntity sender,
    required String chat,
    required List<SenderReadbyEntity> readBy,
    required String type,
    required String file,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LatestMessageEntity;
}