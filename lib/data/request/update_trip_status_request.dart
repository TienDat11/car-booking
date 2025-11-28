// file: update_trip_status_request.dart
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_trip_status_request.g.dart';

@CopyWith()
@JsonSerializable()
class UpdateTripStatusRequest {
  @JsonKey(name: 'status')
  final String status;

  @JsonKey(name: 'reason')
  final String reason;

  const UpdateTripStatusRequest({
    required this.status,
    required this.reason,
  });

  /// JSON -> Model
  factory UpdateTripStatusRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateTripStatusRequestFromJson(json);

  /// Model -> JSON
  Map<String, dynamic> toJson() => _$UpdateTripStatusRequestToJson(this);
}
