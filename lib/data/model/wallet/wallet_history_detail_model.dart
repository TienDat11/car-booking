import 'package:json_annotation/json_annotation.dart';

part 'wallet_history_detail_model.g.dart';

@JsonSerializable(explicitToJson: true)
class WalletHistoryDetailModel {
  @JsonKey(name: '_id')
  final String id;

  final int point;
  final String type;

  final TransactionModel transactionId;

  final DateTime createdAt;
  final DateTime updatedAt;

  @JsonKey(name: '__v')
  final int v;

  WalletHistoryDetailModel({
    required this.id,
    required this.point,
    required this.type,
    required this.transactionId,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory WalletHistoryDetailModel.fromJson(Map<String, dynamic> json) =>
      _$WalletHistoryDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$WalletHistoryDetailModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class TransactionModel {
  @JsonKey(name: '_id')
  final String id;

  final String? code;
  final String? type;
  final int? point;
  final String? method;
  final String? status;

  final DateTime? timeRequested;
  final String? userRequest;
  final String? userAccept;

  final UserAcceptData? userAcceptData;
  final UserRequestData userRequestData;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  @JsonKey(name: '__v')
  final int? v;

  TransactionModel({
    required this.id,
    this.code,
    this.type,
    this.point,
    this.method,
    this.status,
    this.timeRequested,
    this.userRequest,
    this.userAccept,
    this.userAcceptData,
    required this.userRequestData,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionModelToJson(this);
}

@JsonSerializable()
class UserAcceptData {
  final String userId;
  final String fullName;
  final String phone;

  UserAcceptData({
    required this.userId,
    required this.fullName,
    required this.phone,
  });

  factory UserAcceptData.fromJson(Map<String, dynamic> json) =>
      _$UserAcceptDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserAcceptDataToJson(this);
}

@JsonSerializable()
class UserRequestData {
  final String userId;
  final String fullName;
  final String phone;
  final String? licensePlate;
  final String? vehicleBrand;
  final String? vehicleType;

  UserRequestData({
    required this.userId,
    required this.fullName,
    required this.phone,
    this.licensePlate,
    this.vehicleBrand,
    this.vehicleType,
  });

  factory UserRequestData.fromJson(Map<String, dynamic> json) =>
      _$UserRequestDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserRequestDataToJson(this);
}
