// Flutter imports:
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/domain/entities/chat/chat_thread_entity.dart';
import 'package:carbooking/domain/entities/chat/latest_message_entity.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChatItemWidget extends StatelessWidget {
  const ChatItemWidget({
    super.key,
    this.onTap,
    required this.displayName,
    this.latestMessage,
    required this.receivedAt,
    required this.currentUserId,
  });

  final void Function()? onTap;
  final String displayName;
  final LatestMessageEntity? latestMessage;
  final String receivedAt;
  final String currentUserId;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          CustomIcon(
            path: AppSvgs.driverIcSvg,
            size: AppSizes.square.r64,
          ),
          SizedBox(width: AppSizes.width.w16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  displayName,
                  style: AppStyle.heading16SemiBoldTextPrimary,
                ),
                Row(
                  children: [
                    Flexible(
                      child: CustomText(
                        _buildMessageContent(),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: AppStyle.body15RegularSecondary,
                      ),
                    ),
                    if (latestMessage != null &&
                        (latestMessage!.content.isNotEmpty ||
                            latestMessage!.type == 'file')) ...[
                      Container(
                        width: AppSizes.square.r4,
                        height: AppSizes.square.r4,
                        margin:
                            EdgeInsets.symmetric(horizontal: AppSizes.width.w4),
                        decoration: const BoxDecoration(
                          color: AppColor.neutral400,
                          shape: BoxShape.circle,
                        ),
                      ),
                      CustomText(
                        receivedAt,
                        style: AppStyle.body15RegularSecondary,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: AppSizes.width.w8),
          _buildReadStatus(),
        ],
      ),
    );
  }

  String _buildMessageContent() {
    final message = latestMessage;

    if (message == null) {
      return 'Chưa có tin nhắn nào';
    }

    final isFileMessage = message.type == 'file';
    if (isFileMessage) {
      return message.sender.id == currentUserId
          ? 'Bạn đã gửi một ảnh'
          : 'Đã gửi cho bạn một ảnh';
    }

    if (message.content.isEmpty) {
      return 'Chưa có tin nhắn nào';
    }

    return message.content;
  }

  Widget _buildReadStatus() {
    final message = latestMessage;
    if (message == null) return const SizedBox.shrink();

    if (message.sender.id == currentUserId) {
      return const SizedBox.shrink();
    }

    if (message.readBy.isEmpty) return const SizedBox.shrink();

    final hasRead = message.readBy.any((reader) => reader.id == currentUserId);

    if (!hasRead) {
      return CustomIcon(
        path: AppSvgs.redDot,
        size: AppSizes.square.r12,
      );
    }

    return Icon(
      Icons.check_circle,
      color: AppColor.textSecondary,
      size: AppSizes.square.r16,
    );
  }
}
