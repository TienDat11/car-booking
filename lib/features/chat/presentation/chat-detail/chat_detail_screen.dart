// Flutter imports:
import 'package:carbooking/core/di/di_setup.dart';
import 'package:carbooking/core/utils/string_utils.dart';
import 'package:carbooking/domain/enums/message_type.dart';
import 'package:carbooking/features/chat/presentation/chat-detail/bloc/chat_detail_bloc.dart';
import 'package:carbooking/features/common/account/bloc/account_bloc.dart';
import 'package:flutter/material.dart';

// Package imports:
import 'package:auto_route/auto_route.dart';

// Project imports:
import 'package:carbooking/features/chat/presentation/chat-detail/widgets/chat_detail_appbar_widget.dart';
import 'package:carbooking/features/chat/presentation/chat-detail/widgets/message_item_widget.dart';
import 'package:carbooking/features/chat/presentation/chat-detail/widgets/trip_infomation_widget.dart';
import 'package:carbooking/core/constants/app_padding.dart';
import 'package:carbooking/core/constants/app_sizes.dart';
import 'package:carbooking/core/constants/app_svgs.dart';
import 'package:carbooking/core/widgets/bottombar/custom_bottom_bar.dart';
import 'package:carbooking/core/widgets/common/base_view.dart';
import 'package:carbooking/core/widgets/custom-text-field/custom_text_field.dart';
import 'package:carbooking/core/widgets/image/custom_icon.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

@RoutePage()
class ChatDetailScreen extends StatefulWidget {
  final String roomId;

  const ChatDetailScreen({
    super.key,
    required this.roomId,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen>
    with WidgetsBindingObserver {
  late final ChatDetailBloc _bloc;
  late final TextEditingController _textMessageController;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    // chatSession.activeRoomId = widget.roomId;
    _bloc = di.get<ChatDetailBloc>();
    _textMessageController = TextEditingController();
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.minScrollExtent) {
        _bloc.add(ChatDetailEvent.loadMore(roomId: widget.roomId));
      }
    });
    WidgetsBinding.instance.addObserver(this);

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _bloc.add(ChatDetailEvent.initial(roomId: widget.roomId));
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // chatSession.activeRoomId = null;
    _textMessageController.dispose();
    _scrollController.dispose();
    _bloc.add(ChatDetailEvent.leaveRoom(widget.roomId));
    _bloc.close();
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    _scrollToBottom();
  }

  void _scrollToBottom() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handlePop() {
    final hasNewMessage = _bloc.state.receivedMessages.isNotEmpty;
    context.router.pop(hasNewMessage);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didpop) async {
        if (!didpop) {
          _handlePop();
        }
      },
      child: BaseView.bloc(
        bloc: _bloc,
        resizeToAvoidBottomInset: true,
        body: BlocConsumer<ChatDetailBloc, ChatDetailState>(
          bloc: _bloc,
          listener: (context, state) {
            if (state.shouldScrollToBottom) {
              _scrollToBottom();
              _bloc.add(const ChatDetailEvent.resetScrollFlag());
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                ChatDetailAppBarWidget(
                  name: state.roomAddress?.userDriver == state.currentUserId
                      ? state.roomAddress?.userPartnerData.fullName
                      : state.roomAddress?.userDriverData.fullName,
                  ontap: () {
                    SchedulerBinding.instance.addPostFrameCallback((_) {
                      _bloc.add(ChatDetailEvent.leaveRoom(widget.roomId));
                    });
                    _handlePop();
                  },
                ),
                TripInfomationWidget(
                  pickUpAddress:
                      state.roomAddress?.pickupLocationId.address.firstPart,
                  dropOffAddress:
                      state.roomAddress?.dropoffLocationId.address.firstPart,
                  timeCreateAt: state.roomAddress?.dateStart,
                ),
                Expanded(
                  child: state.receivedMessages.isEmpty
                      ? const Center(
                          child: Text(
                            "Chưa có tin nhắn nào",
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : Stack(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                bottom:
                                    MediaQuery.of(context).viewInsets.bottom,
                              ),
                              child: ListView.separated(
                                controller: _scrollController,
                                padding: AppPadding.viewPaddingHori16Veti24,
                                itemCount: state.receivedMessages.length,
                                separatorBuilder: (context, index) {
                                  final current = state.receivedMessages[index];
                                  final next =
                                      index < state.receivedMessages.length - 1
                                          ? state.receivedMessages[index + 1]
                                          : null;
                                  final isSameSender = next != null &&
                                      current.sender.id == next.sender.id;

                                  return SizedBox(
                                    height: isSameSender
                                        ? AppSizes.height.h4
                                        : AppSizes.height.h16,
                                  );
                                },
                                itemBuilder: (context, index) {
                                  final message = state.receivedMessages[index];
                                  final isMe =
                                      message.sender.id == state.currentUserId;

                                  bool isLastInSequence = true;
                                  if (index <
                                      state.receivedMessages.length - 1) {
                                    final next =
                                        state.receivedMessages[index + 1];
                                    isLastInSequence =
                                        message.sender.id != next.sender.id;
                                  }

                                  return MessageItemWidget(
                                    isMe: isMe,
                                    content: message.content,
                                    isLastInSequence: isLastInSequence,
                                    type: MessageType.fromValue(message.type),
                                    file: message.file,
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            );
          },
        ),
        bottomNavigationBar: BlocBuilder<ChatDetailBloc, ChatDetailState>(
          bloc: _bloc,
          builder: (context, state) {
            return SafeArea(
              child: CustomBottomBar(
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () async {
                        final picker = ImagePicker();
                        final pickedFile =
                            await picker.pickImage(source: ImageSource.gallery);

                        if (pickedFile != null) {
                          _bloc.add(
                            ChatDetailEvent.sendFileMessage(
                              roomId: widget.roomId,
                              userId: state.currentUserId,
                              file: pickedFile.path,
                            ),
                          );
                        }
                      },
                      child: CustomIcon(
                        path: AppSvgs.pictureIc,
                        size: AppSizes.square.r24,
                      ),
                    ),
                    SizedBox(width: AppSizes.width.w12),
                    Flexible(
                      child: CustomTextField(
                        controller: _textMessageController,
                        hintText: 'Nhập tin nhắn',
                        onTap: _scrollToBottom,
                      ),
                    ),
                    SizedBox(width: AppSizes.width.w12),
                    GestureDetector(
                      onTap: () {
                        final text = _textMessageController.text.trim();
                        if (text.isNotEmpty) {
                          _bloc.add(ChatDetailEvent.sendMessage(
                            roomId: widget.roomId,
                            message: text,
                            userId: state.currentUserId,
                          ));
                          _textMessageController.clear();
                          _scrollToBottom();
                        }
                      },
                      child: CustomIcon(
                        path: AppSvgs.sendIc,
                        size: AppSizes.square.r20,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
