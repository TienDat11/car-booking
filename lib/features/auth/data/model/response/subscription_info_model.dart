import 'package:json_annotation/json_annotation.dart';

part 'subscription_info_model.g.dart';

@JsonSerializable()
class SubscriptionInfoModel {
  final String? subscriptionType;
  final DateTime? subscriptionEndDate;
  final bool? autoRenewal;

  const SubscriptionInfoModel(
      {this.subscriptionType, this.subscriptionEndDate, this.autoRenewal});

  factory SubscriptionInfoModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionInfoModelFromJson(json);
  Map<String, dynamic> toJson() => _$SubscriptionInfoModelToJson(this);
}
