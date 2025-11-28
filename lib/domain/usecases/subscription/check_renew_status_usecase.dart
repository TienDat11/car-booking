import 'package:carbooking/data/request/renew_activity_body.dart';
import 'package:carbooking/domain/entities/common/check_renew_status_entity.dart';
import 'package:carbooking/domain/repositories/subscription_repository.dart';

class CheckRenewStatusUsecase {
  final SubscriptionRepository subscriptionRepository;

  CheckRenewStatusUsecase({required this.subscriptionRepository});

  Future<CheckRenewStatusEntity> call() {
    return subscriptionRepository.checkRenew();
  }
}
