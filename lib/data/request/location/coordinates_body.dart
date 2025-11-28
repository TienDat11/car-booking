import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'coordinates_body.g.dart';

@CopyWith()
@JsonSerializable(explicitToJson: true)
class CoordinatesBody {
  @JsonKey(name: 'lat')
  final double lat;

  @JsonKey(name: 'lon')
  final double lng;

  CoordinatesBody({
    required this.lat,
    required this.lng,
  });

  factory CoordinatesBody.fromJson(Map<String, dynamic> json) =>
      _$CoordinatesBodyFromJson(json);

  Map<String, dynamic> toJson() => _$CoordinatesBodyToJson(this);
}
