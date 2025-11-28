import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_renew_status_entity.freezed.dart';

@freezed
class CheckRenewStatusEntity with _$CheckRenewStatusEntity {
  const factory CheckRenewStatusEntity({
    required bool enabled,
  }) = _CheckRenewStatusEntity;
}
