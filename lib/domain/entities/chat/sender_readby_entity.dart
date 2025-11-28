import 'package:freezed_annotation/freezed_annotation.dart';

part 'sender_readby_entity.freezed.dart';

@freezed
class SenderReadbyEntity with _$SenderReadbyEntity {
  const factory SenderReadbyEntity({
    required String id,
    required String phone,
    required String fullName,
    required String userType,
  }) = _SenderReadbyEntity;
}