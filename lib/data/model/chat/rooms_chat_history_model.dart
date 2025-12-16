import 'package:carbooking/data/model/auth/user_model.dart';
import 'package:carbooking/data/model/chat/latest_message_model.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/chat/sender_readby_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rooms_chat_history_model.g.dart';

@JsonSerializable(explicitToJson: true)
class RoomsChatHistoryModel implements BaseModel<RoomsChatHistoryEntity> {
  @JsonKey(name: '_id', defaultValue: '')
  final String? id;

  @JsonKey(name: 'users')
  final List<UserModel>? users;

  @JsonKey(name: 'status', defaultValue: '')
  final String? status;

  @JsonKey(name: 'isDeleted', defaultValue: false)
  final bool? isDeleted;

  @JsonKey(name: 'tripId')
  final String? tripId;

  @JsonKey(name: 'createdAt')
  final DateTime? createdAt;

  @JsonKey(name: 'updatedAt')
  final DateTime? updatedAt;

  @JsonKey(name: 'latestMessage')
  final LatestMessageModel? latestMessage;

  const RoomsChatHistoryModel({
    this.id,
    this.users,
    this.status,
    this.isDeleted,
    this.tripId,
    this.createdAt,
    this.updatedAt,
    this.latestMessage,
  });

  factory RoomsChatHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$RoomsChatHistoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$RoomsChatHistoryModelToJson(this);

  @override
  RoomsChatHistoryEntity toEntity() {
    return RoomsChatHistoryEntity(
      id: id ?? '',
      users: (users ?? []).map((u) => u.toEntity()).toList(),
      status: status ?? '',
      isDeleted: isDeleted ?? false,
      tripId: tripId ?? '',
      createdAt: createdAt ?? DateTime.now(),
      updatedAt: updatedAt ?? DateTime.now(),
      latestMessage: latestMessage?.toEntity() ??
          LatestMessageEntity(
              id: '',
              content: '',
              sender: SenderReadbyEntity(
                  id: '', phone: '', fullName: '', userType: ''),
              chat: '',
              readBy: const [],
              type: '',
              file: '',
              createdAt: DateTime.now(),
              updatedAt: DateTime.now()),
    );
  }
}
