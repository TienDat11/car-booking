import 'package:carbooking/domain/enums/notification_icon_type.dart';
import 'package:carbooking/domain/enums/notification_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_entity.freezed.dart';

@freezed
class NotificationEntity with _$NotificationEntity {
  const factory NotificationEntity({
    required String id,
    required String title,
    required String context,
    required NotificationType type,
    required bool isRead,
    required String userAccept,
    required bool isHidden,
    required NotificationIconType iconType,
    required DateTime notificationAt,
    String? tripId,
    String? walletHistoryId,
  }) = _NotificationEntity;
}
