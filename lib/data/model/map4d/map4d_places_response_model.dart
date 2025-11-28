import 'package:json_annotation/json_annotation.dart';
import 'place_result_model.dart';

part 'map4d_places_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class Map4dPlacesResponse {
  final List<PlaceResult>? result;
  final String? code;

  Map4dPlacesResponse({this.result, this.code});

  factory Map4dPlacesResponse.fromJson(Map<String, dynamic> json) =>
      _$Map4dPlacesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$Map4dPlacesResponseToJson(this);
}
