import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_info_entity.freezed.dart';

@freezed
class PaymentInfoEntity with _$PaymentInfoEntity {
  const factory PaymentInfoEntity({
    required String id,
    required String bankName,
    required String accountNumber,
    required String accountHolderName,
    required String qrCode,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _PaymentInfoEntity;
}
