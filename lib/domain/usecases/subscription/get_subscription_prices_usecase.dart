import 'package:carbooking/data/request/renew_activity_body.dart';
import 'package:carbooking/domain/entities/common/package_subscription_entity.dart';
import 'package:carbooking/domain/entities/common/renew_activity_entity.dart';
import 'package:carbooking/domain/repositories/subscription_repository.dart';

class GetSubscriptionPricesUsecase {
  final SubscriptionRepository subscriptionRepository;

  GetSubscriptionPricesUsecase({required this.subscriptionRepository});

  Future<PackageSubscriptionEntity> call() {
    return subscriptionRepository.getPackagePrice();
  }
}
