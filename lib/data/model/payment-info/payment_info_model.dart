import 'dart:convert';

import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/payment-info/payment_info_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'payment_info_model.g.dart';

@JsonSerializable()
class PaymentInfoModel implements BaseModel<PaymentInfoEntity> {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(defaultValue: '')
  final String? bankName;
  @JsonKey(defaultValue: '')
  final String? accountNumber;
  @JsonKey(defaultValue: '')
  final String? accountHolderName;
  @JsonKey(defaultValue: '')
  final String? qrCode;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const PaymentInfoModel({
    this.id,
    this.bankName,
    this.accountNumber,
    this.accountHolderName,
    this.qrCode,
    this.createdAt,
    this.updatedAt,
  });

  factory PaymentInfoModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentInfoModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$PaymentInfoModelToJson(this);

  @override
  PaymentInfoEntity toEntity() {
    return PaymentInfoEntity(
        id: id ?? '',
        bankName: bankName ?? '',
        accountNumber: accountNumber ?? '',
        accountHolderName: accountHolderName ?? '',
        qrCode: qrCode ?? '',
        createdAt: createdAt ?? DateTime.now(),
        updatedAt: updatedAt ?? DateTime.now());
  }
}
