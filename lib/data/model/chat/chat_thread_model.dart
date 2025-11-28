import 'package:carbooking/domain/entities/chat/chat_thread_entity.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:carbooking/data/model/auth/user_model.dart';
import 'package:carbooking/domain/enums/chat_status.dart';

part 'chat_thread_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ChatThreadModel implements BaseModel<ChatThreadEntity> {
  @JsonKey(name: '_id', defaultValue: '')
  final String? id;

  @JsonKey(name: 'users')
  final List<UserModel>? users;

  @JsonKey(name: 'status', defaultValue: '')
  final String? status; // hoặc ChatStatus? nếu bạn muốn enum

  @JsonKey(name: 'isDeleted', defaultValue: false)
  final bool? isDeleted;

  @JsonKey(name: 'createdAt')
  final DateTime? createdAt;

  @JsonKey(name: 'updatedAt')
  final DateTime? updatedAt;

  @JsonKey(name: '__v', defaultValue: 0)
  final int? version;

  const ChatThreadModel({
    this.id,
    this.users,
    this.status,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.version,
  });

  factory ChatThreadModel.fromJson(Map<String, dynamic> json) =>
      _$ChatThreadModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChatThreadModelToJson(this);

  @override
  ChatThreadEntity toEntity() {
    return ChatThreadEntity(
      id: id ?? '',
      users: (users ?? []).map((u) => u.toEntity()).toList(),
      status: ChatStatus.fromValue(status),
      isDeleted: isDeleted ?? false,
      createdAt: createdAt ?? DateTime.now(),
      updatedAt: updatedAt ?? DateTime.now(),
      version: version ?? 0,
    );
  }
}
