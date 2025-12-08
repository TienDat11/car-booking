import 'package:json_annotation/json_annotation.dart';

part 'goong_autocomplete_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GoongAutocompleteResponse {
  final List<GoongPrediction>? predictions;
  final String? status;

  GoongAutocompleteResponse({this.predictions, this.status});

  factory GoongAutocompleteResponse.fromJson(Map<String, dynamic> json) =>
      _$GoongAutocompleteResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GoongAutocompleteResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GoongPrediction {
  final String? description;
  @JsonKey(name: 'place_id')
  final String? placeId;
  @JsonKey(name: 'structured_formatting')
  final GoongStructuredFormatting? structuredFormatting;
  final GoongCompound? compound;

  GoongPrediction({
    this.description,
    this.placeId,
    this.structuredFormatting,
    this.compound,
  });

  factory GoongPrediction.fromJson(Map<String, dynamic> json) =>
      _$GoongPredictionFromJson(json);

  Map<String, dynamic> toJson() => _$GoongPredictionToJson(this);
}

@JsonSerializable()
class GoongStructuredFormatting {
  @JsonKey(name: 'main_text')
  final String? mainText;
  @JsonKey(name: 'secondary_text')
  final String? secondaryText;

  GoongStructuredFormatting({this.mainText, this.secondaryText});

  factory GoongStructuredFormatting.fromJson(Map<String, dynamic> json) =>
      _$GoongStructuredFormattingFromJson(json);

  Map<String, dynamic> toJson() => _$GoongStructuredFormattingToJson(this);
}

@JsonSerializable()
class GoongCompound {
  final String? district;
  final String? commune;
  final String? province;

  GoongCompound({this.district, this.commune, this.province});

  factory GoongCompound.fromJson(Map<String, dynamic> json) =>
      _$GoongCompoundFromJson(json);

  Map<String, dynamic> toJson() => _$GoongCompoundToJson(this);
}
