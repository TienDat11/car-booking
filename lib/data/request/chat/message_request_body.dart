import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'message_request_body.g.dart';

@CopyWith()
@JsonSerializable()
class MessageRequestBody {
  final String chat;
  final String content;

  MessageRequestBody({
    required this.chat,
    required this.content,
  });

  factory MessageRequestBody.fromJson(Map<String, dynamic> json) =>
      _$MessageRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$MessageRequestBodyToJson(this);
}
