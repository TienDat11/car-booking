import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/common/package_subscription_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'package_subscription_model.g.dart';

@JsonSerializable()
class PackageSubscriptionModel implements BaseModel<PackageSubscriptionEntity> {
  @JsonKey(name: 'daily')
  final int? daily;
  @JsonKey(name: 'monthly')
  final int? monthly;

  const PackageSubscriptionModel({
    this.daily,
    this.monthly
  });

  factory PackageSubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$PackageSubscriptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$PackageSubscriptionModelToJson(this);

  @override
  PackageSubscriptionEntity toEntity() {
    return PackageSubscriptionEntity(
      daily: daily ?? 0,
      monthly: monthly ?? 0);
  }
}
