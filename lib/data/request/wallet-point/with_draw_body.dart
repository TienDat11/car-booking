import 'package:json_annotation/json_annotation.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'with_draw_body.g.dart';

@CopyWith()
@JsonSerializable()
class WithDrawBody {
  final int point;
  final String receiverAccountNumber;
  final String receiverBankName;

  WithDrawBody({
    required this.point,
    required this.receiverAccountNumber,
    required this.receiverBankName,
  });

  factory WithDrawBody.fromJson(Map<String, dynamic> json) =>
      _$WithDrawBodyFromJson(json);

  Map<String, dynamic> toJson() => _$WithDrawBodyToJson(this);
}
