import 'package:carbooking/data/model/base/base_model.dart';
import 'package:carbooking/domain/entities/chat/upload_file_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_file_model.g.dart';

@JsonSerializable()
class UploadFileModel implements BaseModel<UploadFileEntity> {
  @JsonKey(name: 'url', defaultValue: '')
  final String? url;

  const UploadFileModel({this.url});

  factory UploadFileModel.fromJson(Map<String, dynamic> json) =>
      _$UploadFileModelFromJson(json);

  Map<String, dynamic> toJson() => _$UploadFileModelToJson(this);

  @override
  UploadFileEntity toEntity() {
    return UploadFileEntity(
      url: url ?? '',
    );
  }
}
