import 'package:json_annotation/json_annotation.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'deposit_body.g.dart';

@CopyWith()
@JsonSerializable()
class DepositBody {
  final int point;

  DepositBody({required this.point});

  factory DepositBody.fromJson(Map<String, dynamic> json) =>
      _$DepositBodyFromJson(json);

  Map<String, dynamic> toJson() => _$DepositBodyToJson(this);
}
