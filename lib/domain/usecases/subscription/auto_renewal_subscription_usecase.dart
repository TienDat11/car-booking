import 'package:carbooking/data/request/renew_activity_body.dart';
import 'package:carbooking/data/request/update_auto_renewal_body.dart';
import 'package:carbooking/domain/repositories/subscription_repository.dart';

class AutoRenewalSubscriptionUsecase {
  final SubscriptionRepository subscriptionRepository;

  AutoRenewalSubscriptionUsecase({required this.subscriptionRepository});

  Future<String> call(String userId, UpdateAutoRenewalBody body) {
    return subscriptionRepository.autoRenewal(userId, body);
  }
}
