import 'package:json_annotation/json_annotation.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'notification_req.g.dart';

@CopyWith()
@JsonSerializable()
class NotificationReq {
  final int limit;
  final int offset;
  final bool? isRead;

  const NotificationReq({
    required this.limit,
    required this.offset,
    this.isRead,
  });

  /// fromJson
  factory NotificationReq.fromJson(Map<String, dynamic> json) =>
      _$NotificationReqFromJson(json);

  /// toJson
  Map<String, dynamic> toJson() => _$NotificationReqToJson(this);
}
