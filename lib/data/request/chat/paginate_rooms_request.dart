import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'paginate_rooms_request.g.dart';

@CopyWith()
@JsonSerializable()
class PaginateRoomsRequest {
  @JsonKey(name: 'limit')
  final int limit;

  @JsonKey(name: 'offset')
  final int offset;

  const PaginateRoomsRequest({
    required this.limit,
    required this.offset,
  });

  factory PaginateRoomsRequest.fromJson(Map<String, dynamic> json) =>
      _$PaginateRoomsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PaginateRoomsRequestToJson(this);
}