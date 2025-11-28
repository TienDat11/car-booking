import 'package:json_annotation/json_annotation.dart';

part 'refresh_token_body.g.dart';

@JsonSerializable()
class RefreshTokenBody {
  @JsonKey(name: 'refreshToken')
  final String refreshToken;

  @JsonKey(name: 'accessToken')
  final String accessToken;

  RefreshTokenBody({
    required this.refreshToken,
    required this.accessToken,
  });

  factory RefreshTokenBody.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenBodyFromJson(json);

  Map<String, dynamic> toJson() => _$RefreshTokenBodyToJson(this);
}
