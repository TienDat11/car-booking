import 'package:json_annotation/json_annotation.dart';

part 'map4d_location_model.g.dart';

double? _toDouble(Object? v) => v == null ? null : (v as num).toDouble();

@JsonSerializable()
class Map4dLocationModel {
  @JsonKey(fromJson: _toDouble)
  final double? lng;

  @JsonKey(fromJson: _toDouble)
  final double? lat;

  Map4dLocationModel({this.lng, this.lat});

  factory Map4dLocationModel.fromJson(Map<String, dynamic> json) =>
      _$Map4dLocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$Map4dLocationModelToJson(this);
}
