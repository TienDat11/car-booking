import 'package:json_annotation/json_annotation.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'update_auto_renewal_body.g.dart';

@CopyWith()
@JsonSerializable()
class UpdateAutoRenewalBody {
  final bool autoRenewal;

  UpdateAutoRenewalBody({
    required this.autoRenewal,
  });

  factory UpdateAutoRenewalBody.fromJson(Map<String, dynamic> json) =>
      _$UpdateAutoRenewalBodyFromJson(json);

  Map<String, dynamic> toJson() {
    final json = _$UpdateAutoRenewalBodyToJson(this);
    json['autoRenewal'] = autoRenewal.toString(); // ✅ convert bool → string
    return json;
  }
}
