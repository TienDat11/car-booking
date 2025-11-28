import 'package:carbooking/data/model/notification-model/notification_data_model.dart';
import 'package:carbooking/domain/entities/notification/notification_entity.dart';
import 'package:carbooking/domain/enums/notification_icon_type.dart';
import 'package:carbooking/domain/enums/notification_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification_model.g.dart';

@JsonSerializable(explicitToJson: true)
class NotificationModel {
  @JsonKey(name: '_id')
  final String id;
  final String title;
  final String context;
  final String type;
  final bool isRead;
  final String userAccept;
  final bool isHidden;
  @JsonKey(defaultValue: '')
  final String? iconType;
  final DateTime notificationAt;
  final NotificationDataModel? data;
  final DateTime createdAt;
  final DateTime updatedAt;
  @JsonKey(name: '__v')
  final int v;

  NotificationModel({
    required this.id,
    required this.title,
    required this.context,
    required this.type,
    required this.isRead,
    required this.userAccept,
    required this.isHidden,
    this.iconType,
    required this.notificationAt,
    this.data,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);

  /// convert sang entity
  NotificationEntity toEntity() => NotificationEntity(
        id: id,
        title: title,
        context: context,
        type: NotificationType.fromValue(type),
        iconType: NotificationIconType.fromValue(iconType),
        isRead: isRead,
        userAccept: userAccept,
        isHidden: isHidden,
        notificationAt: notificationAt,
        tripId: data?.tripId,
        walletHistoryId: data?.walletHistoryId,
      );
}
