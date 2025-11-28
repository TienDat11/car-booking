import 'package:json_annotation/json_annotation.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'transfer_body.g.dart';

@CopyWith()
@JsonSerializable()
class TransferBody {
  final String phone;
  final String nameAccept;
  final int point;

  TransferBody({
    required this.phone,
    required this.nameAccept,
    required this.point,
  });

  factory TransferBody.fromJson(Map<String, dynamic> json) =>
      _$TransferBodyFromJson(json);

  Map<String, dynamic> toJson() => _$TransferBodyToJson(this);
}
