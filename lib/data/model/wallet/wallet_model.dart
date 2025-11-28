import 'package:json_annotation/json_annotation.dart';
import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/wallet/wallet_entity.dart';

part 'wallet_model.g.dart';

@JsonSerializable()
class WalletModel implements BaseModel<WalletEntity> {
  @JsonKey(name: '_id')
  final String id;
  final int point;
  final String userId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const WalletModel({
    required this.id,
    required this.point,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) =>
      _$WalletModelFromJson(json);
  Map<String, dynamic> toJson() => _$WalletModelToJson(this);

  @override
  WalletEntity toEntity() => WalletEntity(id: id, point: point, userId: userId);
}
