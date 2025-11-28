import 'package:carbooking/domain/entities/contact/contact_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'contact_model.g.dart';

@JsonSerializable(includeIfNull: false)
class ContactModel {
  @JsonKey(name: 'zalolink')
  final String? zaloLink;

  const ContactModel({this.zaloLink});

  factory ContactModel.fromJson(Map<String, dynamic> json) =>
      _$ContactModelFromJson(json);

  Map<String, dynamic> toJson() => _$ContactModelToJson(this);

  ContactEntity toEntity() {
    return ContactEntity(zaloLink: zaloLink ?? '');
  }
}
