import 'package:json_annotation/json_annotation.dart';
import 'package:carbooking/domain/entities/auth/auth_tokens_entity.dart';

part 'auth_tokens_model.g.dart';

@JsonSerializable()
class AuthTokensModel {
  final String accessToken;
  final String refreshToken;

  const AuthTokensModel(
      {required this.accessToken, required this.refreshToken});

  factory AuthTokensModel.fromJson(Map<String, dynamic> json) =>
      _$AuthTokensModelFromJson(json);
  Map<String, dynamic> toJson() => _$AuthTokensModelToJson(this);

  AuthTokensEntity toEntity() =>
      AuthTokensEntity(accessToken: accessToken, refreshToken: refreshToken);
}
