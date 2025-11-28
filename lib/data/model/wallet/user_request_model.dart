import 'package:json_annotation/json_annotation.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/wallet/user_request_entity.dart';

part 'user_request_model.g.dart';

@JsonSerializable()
class UserRequestModel implements BaseModel<UserRequestEntity> {
  @JsonKey(defaultValue: '')
  final String? userId;
  @JsonKey(defaultValue: '')
  final String? fullName;
  @JsonKey(defaultValue: '')
  final String? phone;

  const UserRequestModel({this.userId, this.fullName, this.phone});

  factory UserRequestModel.fromJson(Map<String, dynamic> json) =>
      _$UserRequestModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserRequestModelToJson(this);

  @override
  UserRequestEntity toEntity() => UserRequestEntity(
        userId: userId ?? '',
        fullName: fullName ?? '',
        phone: phone ?? '',
      );
}
