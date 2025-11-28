import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/common/check_renew_status_entity.dart';
import 'package:carbooking/domain/entities/common/package_subscription_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_renew_status_model.g.dart';

@JsonSerializable()
class CheckRenewStatusModel implements BaseModel<CheckRenewStatusEntity> {
  @JsonKey(name: 'enabled')
  final bool? enabled;

  const CheckRenewStatusModel({
    this.enabled,
  });

  factory CheckRenewStatusModel.fromJson(Map<String, dynamic> json) =>
      _$CheckRenewStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$CheckRenewStatusModelToJson(this);

  @override
  CheckRenewStatusEntity toEntity() {
    return CheckRenewStatusEntity(enabled: enabled ?? false);
  }
}
