import 'package:json_annotation/json_annotation.dart';

part 'fetch_suggestion_request.g.dart';

@JsonSerializable()
class FetchSuggestionRequest {
  final String text;
  final MFLocationComponent? location;
  final bool acronym;

  FetchSuggestionRequest({
    required this.text,
    this.location,
    this.acronym = false,
  });

  // Factory method to create an instance from a JSON map
  factory FetchSuggestionRequest.fromJson(Map<String, dynamic> json) =>
      _$FetchSuggestionRequestFromJson(json);

  // Method to convert the object to a JSON map
  Map<String, dynamic> toJson() => _$FetchSuggestionRequestToJson(this);
}

@JsonSerializable()
class MFLocationComponent {
  final double? lat;
  final double? lng;

  MFLocationComponent({this.lat, this.lng});

  factory MFLocationComponent.fromJson(Map<String, dynamic> json) =>
      _$MFLocationComponentFromJson(json);

  Map<String, dynamic> toJson() => _$MFLocationComponentToJson(this);
}
