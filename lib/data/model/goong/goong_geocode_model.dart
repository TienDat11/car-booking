import 'package:json_annotation/json_annotation.dart';
import 'goong_place_detail_model.dart';

part 'goong_geocode_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GoongGeocodeResponse {
  final List<GoongGeocodeResult>? results;
  final String? status;

  GoongGeocodeResponse({this.results, this.status});

  factory GoongGeocodeResponse.fromJson(Map<String, dynamic> json) =>
      _$GoongGeocodeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GoongGeocodeResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GoongGeocodeResult {
  @JsonKey(name: 'address_components')
  final List<GoongAddressComponent>? addressComponents;
  @JsonKey(name: 'formatted_address')
  final String? formattedAddress;
  final GoongGeometry? geometry;
  @JsonKey(name: 'place_id')
  final String? placeId;

  GoongGeocodeResult({
    this.addressComponents,
    this.formattedAddress,
    this.geometry,
    this.placeId,
  });

  factory GoongGeocodeResult.fromJson(Map<String, dynamic> json) =>
      _$GoongGeocodeResultFromJson(json);

  Map<String, dynamic> toJson() => _$GoongGeocodeResultToJson(this);
}

@JsonSerializable()
class GoongAddressComponent {
  @JsonKey(name: 'long_name')
  final String? longName;
  @JsonKey(name: 'short_name')
  final String? shortName;

  GoongAddressComponent({this.longName, this.shortName});

  factory GoongAddressComponent.fromJson(Map<String, dynamic> json) =>
      _$GoongAddressComponentFromJson(json);

  Map<String, dynamic> toJson() => _$GoongAddressComponentToJson(this);
}
