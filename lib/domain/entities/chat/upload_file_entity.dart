import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_file_entity.freezed.dart';

@freezed
class UploadFileEntity with _$UploadFileEntity {
  const factory UploadFileEntity({
    required String url,
  }) = _UploadFileEntity;
}