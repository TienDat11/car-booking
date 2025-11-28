import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_request_entity.freezed.dart';

@freezed
class UserRequestEntity with _$UserRequestEntity {
  const factory UserRequestEntity({
    required String userId,
    required String fullName,
    required String phone,
  }) = _UserRequestEntity;
}