import 'package:freezed_annotation/freezed_annotation.dart';

part 'withdraw_info_entity.freezed.dart';

@freezed
class WithdrawInfoEntity with _$WithdrawInfoEntity {
  const factory WithdrawInfoEntity({
    required String receiverName,
    required String accountNumber,
    required String bankName,
  }) = _WithdrawInfoEntity;
}
