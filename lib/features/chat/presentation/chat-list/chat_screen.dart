// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/utils/datetime_utils.dart';
import 'package:carbooking/domain/entities/chat/rooms_chat_history_entity.dart';
import 'package:carbooking/features/chat/presentation/chat-list/bloc/chat_list_bloc.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/core/routes/app_router.gr.dart';
import 'package:carbooking/features/chat/presentation/chat-list/widgets/chat_item_widget.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_color.dart';
import 'package:carbooking/core/widgets/appbar/custom_appbar.dart';
import 'package:carbooking/core/widgets/card/custom_card.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/divider/custom_divider.dart';
import 'package:carbooking/core/widgets/button/custom_button.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class ChatScreen extends StatefulWidget {
  final String currentUserId;
  const ChatScreen({super.key, required this.currentUserId});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late final ChatListBloc _bloc;

  @override
  void initState() {
    _bloc = di.get<ChatListBloc>();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const ChatListEvent.initial());
    });
    super.initState();
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      appBar: CustomAppbar(
        showBack: true,
        onBack: () {
          if (Navigator.of(context).canPop()) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) context.router.pop(true);
            });
          }
        },
        title: 'Tin nhắn',
        subTitle: 'Tin nhắn sẽ được duy trì trong 24h sau chuyến đi.',
      ),
      body: BlocBuilder<ChatListBloc, ChatListState>(
        builder: (context, state) {
          final chatRooms = state.chatRooms;

          if (state.isInitialLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (chatRooms.isEmpty) {
            return const Center(child: Text("Bạn chưa có đoạn chat nào"));
          }

          return SingleChildScrollView(
            child: CustomCard(
              child: Column(
                children: [
                  ListView.separated(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: chatRooms.length,
                    separatorBuilder: (_, __) =>
                        CustomDivider(height: AppSizes.height.h24),
                    itemBuilder: (context, index) {
                      final room = chatRooms[index];
                      final otherUser = room.users.firstWhere(
                        (u) => u.id != widget.currentUserId,
                        orElse: () => room.users.first,
                      );
                      return ChatItemWidget(
                        key: ValueKey(room.latestMessage?.id),
                        displayName: otherUser.fullName,
                        latestMessage: room.latestMessage,
                        currentUserId: widget.currentUserId,
                        receivedAt: room.latestMessage != null
                            ? DatetimeUtils.formatHourWithAmPm(
                                room.latestMessage!.createdAt,
                              )
                            : '',
                        onTap: () => onTapChatDetail(
                          room.id,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void onTapChatDetail(String roomId) async {
    final result = await context.router.push(
      ChatDetailRoute(roomId: roomId),
    );

    if (result == true && mounted) {
      _bloc.add(const ChatListEvent.initial());
    }
  }
}
