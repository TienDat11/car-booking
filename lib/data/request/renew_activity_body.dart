import 'package:json_annotation/json_annotation.dart';
import 'package:copy_with_extension/copy_with_extension.dart';

part 'renew_activity_body.g.dart';

@CopyWith()
@JsonSerializable()
class RenewActivityBody {
  final String type;
  final bool autoRenewal;

  RenewActivityBody({
    required this.type,
    required this.autoRenewal,
  });

  factory RenewActivityBody.fromJson(Map<String, dynamic> json) =>
      _$RenewActivityBodyFromJson(json);

  Map<String, dynamic> toJson() => _$RenewActivityBodyToJson(this);

  // /// Helper: convert from UI selection (index, etc.)
  // factory RenewActivityBody.fromPackage(
  //     {required String packageType, required bool isAutoRenew}) {
  //   return RenewActivityBody(
  //     type:
  //         packageType == "day" ? "daily_subscription" : "monthly_subscription",
  //     autoRenewal: isAutoRenew,
  //   );
  // }
}
