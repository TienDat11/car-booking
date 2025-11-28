import 'package:json_annotation/json_annotation.dart';

part 'notification_data_model.g.dart';

@JsonSerializable()
class NotificationDataModel {
  final String? tripId;
  final String? walletHistoryId;

  NotificationDataModel({
    this.tripId,
    this.walletHistoryId,
  });

  factory NotificationDataModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationDataModelToJson(this);
}
