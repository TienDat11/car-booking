import 'package:carbooking/data/request/renew_activity_body.dart';
import 'package:carbooking/data/request/update_auto_renewal_body.dart';
import 'package:carbooking/domain/entities/common/check_renew_status_entity.dart';
import 'package:carbooking/domain/entities/common/package_subscription_entity.dart';
import 'package:carbooking/domain/entities/common/renew_activity_entity.dart';

abstract class SubscriptionRepository {
  Future<RenewActivityEntity> renew(RenewActivityBody body);
  Future<PackageSubscriptionEntity> getPackagePrice();
  Future<String> autoRenewal(String userId, UpdateAutoRenewalBody body);
  Future<CheckRenewStatusEntity> checkRenew();
}