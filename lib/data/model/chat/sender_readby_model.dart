import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/chat/sender_readby_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sender_readby_model.g.dart';

@JsonSerializable()
class SenderReadbyModel implements BaseModel<SenderReadbyEntity> {
  @JsonKey(name: '_id', defaultValue: '')
  final String? id;

  @JsonKey(name: 'phone', defaultValue: '')
  final String? phone;

  @JsonKey(name: 'fullName', defaultValue: '')
  final String? fullName;

  @JsonKey(name: 'userType', defaultValue: '')
  final String? userType;

  const SenderReadbyModel({
    this.id,
    this.phone,
    this.fullName,
    this.userType,
  });

  factory SenderReadbyModel.fromJson(Map<String, dynamic> json) =>
      _$SenderReadbyModelFromJson(json);

  Map<String, dynamic> toJson() => _$SenderReadbyModelToJson(this);

  @override
  SenderReadbyEntity toEntity() {
    return SenderReadbyEntity(
      id: id ?? '',
      phone: phone ?? '',
      fullName: fullName ?? '',
      userType: userType ?? '',
    );
  }
}
