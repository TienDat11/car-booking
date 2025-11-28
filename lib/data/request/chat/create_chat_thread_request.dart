import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_chat_thread_request.g.dart';

@CopyWith()
@JsonSerializable()
class CreateChatThreadRequest {
  @JsonKey(name: 'users')
  final List<String> users;

  const CreateChatThreadRequest({
    required this.users,
  });

  factory CreateChatThreadRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateChatThreadRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateChatThreadRequestToJson(this);
}