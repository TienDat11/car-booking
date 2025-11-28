import 'package:freezed_annotation/freezed_annotation.dart';

part 'package_subscription_entity.freezed.dart';

@freezed
class PackageSubscriptionEntity with _$PackageSubscriptionEntity {
  const factory PackageSubscriptionEntity({
    required int daily,
    required int monthly,
  }) = _PackageSubscriptionEntity;
}
