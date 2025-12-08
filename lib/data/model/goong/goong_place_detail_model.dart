import 'package:json_annotation/json_annotation.dart';

part 'goong_place_detail_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GoongPlaceDetailResponse {
  final GoongPlaceDetail? result;
  final String? status;

  GoongPlaceDetailResponse({this.result, this.status});

  factory GoongPlaceDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$GoongPlaceDetailResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GoongPlaceDetailResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GoongPlaceDetail {
  @JsonKey(name: 'place_id')
  final String? placeId;
  final String? name;
  @JsonKey(name: 'formatted_address')
  final String? formattedAddress;
  final GoongGeometry? geometry;

  GoongPlaceDetail({
    this.placeId,
    this.name,
    this.formattedAddress,
    this.geometry,
  });

  factory GoongPlaceDetail.fromJson(Map<String, dynamic> json) =>
      _$GoongPlaceDetailFromJson(json);

  Map<String, dynamic> toJson() => _$GoongPlaceDetailToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GoongGeometry {
  final GoongLocation? location;

  GoongGeometry({this.location});

  factory GoongGeometry.fromJson(Map<String, dynamic> json) =>
      _$GoongGeometryFromJson(json);

  Map<String, dynamic> toJson() => _$GoongGeometryToJson(this);
}

@JsonSerializable()
class GoongLocation {
  final double? lat;
  final double? lng;

  GoongLocation({this.lat, this.lng});

  factory GoongLocation.fromJson(Map<String, dynamic> json) =>
      _$GoongLocationFromJson(json);

  Map<String, dynamic> toJson() => _$GoongLocationToJson(this);
}
