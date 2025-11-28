import 'package:carbooking/domain/entities/payment-info/payment_info_entity.dart';

abstract class PaymentInfoRepository {
  Future<List<PaymentInfoEntity>> getPaymentInfo();
}
