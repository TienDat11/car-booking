import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'leave_room_request.g.dart';

@CopyWith()
@JsonSerializable()
class LeaveRoomRequest {
  final String roomId;

  LeaveRoomRequest({required this.roomId});

  /// Trả về payload đúng với BE (chỉ là string)
  dynamic toSocketPayload() => roomId;
}
