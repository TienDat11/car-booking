// Flutter imports:
import 'package:auto_route/auto_route.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/network/remote_config.dart';
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/domain/enums/message_type.dart';
import 'package:flutter/material.dart';

// Project imports:
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_style.dart';
import 'package:carbooking/core/widgets/text/custom_text.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MessageItemWidget extends StatelessWidget {
  const MessageItemWidget({
    super.key,
    required this.isMe,
    required this.content,
    required this.isLastInSequence,
    required this.type,
    required this.file,
  });

  final bool isMe;
  final String content;
  final bool isLastInSequence;
  final MessageType type;
  final String file;

  static final String baseUrl = RemoteConfig.kBaseURL;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (!isMe) ...[
          if (isLastInSequence)
            SvgPicture.asset(
              AppSvgs.driverIcSvg,
              width: AppSizes.width.w32,
              height: AppSizes.width.w32,
            )
          else
            SizedBox(width: AppSizes.width.w32),
          SizedBox(width: AppSizes.width.w8),
        ],
        Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.7,
          ),
          padding: type == MessageType.text
              ? EdgeInsets.symmetric(
                  horizontal: AppSizes.width.w12,
                  vertical: AppSizes.height.h4,
                )
              : EdgeInsets.zero,
          decoration: BoxDecoration(
            color: type == MessageType.text
                ? (isMe ? AppColor.primary : AppColor.neutral100)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(AppSizes.square.r16).copyWith(
              bottomLeft: Radius.circular(
                isMe ? AppSizes.square.r16 : AppSizes.square.r4,
              ),
            ),
          ),
          child: _buildMessageContent(context),
        ),
      ],
    );
  }

  Widget _buildMessageContent(BuildContext context) {
    if (type == MessageType.file) {
      final url = file.startsWith("http") ? file : "$baseUrl/$file";

      return GestureDetector(
        onTap: () => context.router.push(FullImageRoute(imageUrl: url)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppSizes.square.r12),
          child: Image.network(
            url,
            width: 160,
            height: 160,
            fit: BoxFit.cover,

            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                width: 160,
                height: 160,
                color: Colors.black12,
                alignment: Alignment.center,
                child: const SizedBox(
                  width: 32,
                  height: 32,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                ),
              );
            },

            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 160,
                height: 160,
                color: Colors.black12,
                alignment: Alignment.center,
                child: const Icon(
                  Icons.broken_image,
                  color: Colors.grey,
                  size: 48,
                ),
              );
            },
          ),
        ),
      );
    }

    return CustomText(
      content,
      style: AppStyle.k16RegularWhite.copyWith(
        color: isMe ? AppColor.white : AppColor.textBlack,
      ),
      softWrap: true,
      overflow: TextOverflow.visible,
    );
  }
}
