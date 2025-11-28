import 'package:carbooking/domain/entities/common/renew_activity_entity.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/enums/subscription_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'renew_activity_model.g.dart';

@JsonSerializable()
class RenewActivityModel implements BaseModel<RenewActivityEntity> {
  @JsonKey(name: 'type')
  final String? type;

  @JsonKey(name: 'autoRenewal', defaultValue: false)
  final bool? autoRenewal;

  @JsonKey(name: 'point')
  final int? point;

  @JsonKey(name: 'subscriptionType')
  final SubscriptionType? subscriptionType;

  @JsonKey(name: 'subscriptionEndDate')
  final DateTime? subscriptionEndDate;

  const RenewActivityModel({
    this.type,
    this.autoRenewal,
    this.point,
    this.subscriptionType,
    this.subscriptionEndDate,
  });

  factory RenewActivityModel.fromJson(Map<String, dynamic> json) =>
      _$RenewActivityModelFromJson(json);

  Map<String, dynamic> toJson() => _$RenewActivityModelToJson(this);

  @override
  RenewActivityEntity toEntity() {
    return RenewActivityEntity(
      packageType: type ?? '',
      isAutoRenew: autoRenewal ?? false,
      point: point ?? 0,
      subscriptionType: subscriptionType ?? SubscriptionType.daily_subscription,
      subscriptionEndDate: subscriptionEndDate ?? DateTime.now(),
    );
  }
}
