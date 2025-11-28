import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'join_room_request.g.dart';

@CopyWith()
@JsonSerializable()
class JoinRoomRequest {
  final String roomId;

  JoinRoomRequest({required this.roomId});

  dynamic toSocketPayload() => roomId;
}