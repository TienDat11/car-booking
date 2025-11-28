import 'package:carbooking/data/model/map4d/map4d_location_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'place_result_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PlaceResult {
  final String? id;
  final String? name;
  final String? address;
  final Map4dLocationModel? location;

  @JsonKey(defaultValue: <String>[])
  final List<String>? types;

  PlaceResult({
    this.id,
    this.name,
    this.address,
    this.location,
    this.types,
  });

  factory PlaceResult.fromJson(Map<String, dynamic> json) =>
      _$PlaceResultFromJson(json);

  Map<String, dynamic> toJson() => _$PlaceResultToJson(this);
}
