import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'file_message_request.g.dart';

@CopyWith()
@JsonSerializable()
class FileMessageRequest {
  @JsonKey(name: 'roomId')
  final String roomId;
  final String file;

  FileMessageRequest({
    required this.roomId,
    required this.file,
  });

  factory FileMessageRequest.fromJson(Map<String, dynamic> json) =>
      _$FileMessageRequestFromJson(json);

  Map<String, dynamic> toJson() => _$FileMessageRequestToJson(this);
}
