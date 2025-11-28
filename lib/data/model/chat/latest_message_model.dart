import 'package:carbooking/data/model/chat/sender_readby_model.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/chat/sender_readby_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'latest_message_model.g.dart';

@JsonSerializable(explicitToJson: true)
class LatestMessageModel implements BaseModel<LatestMessageEntity> {
  @JsonKey(name: '_id', defaultValue: '')
  final String? id;

  @JsonKey(name: 'content', defaultValue: '')
  final String? content;

  @JsonKey(name: 'sender')
  final SenderReadbyModel? sender;

  @JsonKey(name: 'chat', defaultValue: '')
  final String? chat;

  @JsonKey(name: 'readBy', defaultValue: [])
  final List<SenderReadbyModel>? readBy;

  @JsonKey(name: 'type', defaultValue: 'text')
  final String? type;

  @JsonKey(name: 'file', defaultValue: 'file')
  final String? file;

  @JsonKey(name: 'createdAt')
  final DateTime? createdAt;

  @JsonKey(name: 'updatedAt')
  final DateTime? updatedAt;

  const LatestMessageModel({
    this.id,
    this.content,
    this.sender,
    this.chat,
    this.readBy,
    this.type,
    this.file,
    this.createdAt,
    this.updatedAt,
  });

  factory LatestMessageModel.fromJson(Map<String, dynamic> json) =>
      _$LatestMessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$LatestMessageModelToJson(this);

  @override
  LatestMessageEntity toEntity() {
    return LatestMessageEntity(
      id: id ?? '',
      content: content ?? '',
      sender: sender?.toEntity() ??
          SenderReadbyEntity(id: '', phone: '', fullName: '', userType: ''),
      chat: chat ?? '',
      readBy: (readBy ?? []).map((e) => e.toEntity()).toList(),
      type: type ?? '',
      file: file ?? '',
      createdAt: createdAt ?? DateTime.now(),
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }
}
