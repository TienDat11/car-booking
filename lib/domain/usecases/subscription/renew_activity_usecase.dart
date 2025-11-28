import 'package:carbooking/data/request/renew_activity_body.dart';
import 'package:carbooking/domain/entities/common/renew_activity_entity.dart';
import 'package:carbooking/domain/repositories/subscription_repository.dart';

class RenewActivityUsecase {
  final SubscriptionRepository subscriptionRepository;

  RenewActivityUsecase({required this.subscriptionRepository});

  Future<RenewActivityEntity> call(RenewActivityBody body) {
    return subscriptionRepository.renew(body);
  }
}
