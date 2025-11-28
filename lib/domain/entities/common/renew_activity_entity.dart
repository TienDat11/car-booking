import 'package:carbooking/domain/enums/subscription_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'renew_activity_entity.freezed.dart';

@freezed
class RenewActivityEntity with _$RenewActivityEntity {
  const factory RenewActivityEntity({
    required String packageType,
    required bool isAutoRenew,
    required int point,
    required SubscriptionType subscriptionType,
    required DateTime subscriptionEndDate,
  }) = _RenewActivityEntity;
}
