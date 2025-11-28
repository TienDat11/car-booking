import 'package:carbooking/domain/entities/payment-info/payment_info_entity.dart';
import 'package:carbooking/domain/repositories/payment_info_repository.dart';

class PaymentInfoUsecase {
  final PaymentInfoRepository paymentInfoRepository;

  PaymentInfoUsecase(this.paymentInfoRepository);

  Future<List<PaymentInfoEntity>> call() {
    return paymentInfoRepository.getPaymentInfo();
  }
}
