import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/chat/presentation/cubits/chat_cubit.dart';
import 'package:taskora/features/chat/presentation/cubits/chat_state.dart';

class PrivateChatView extends StatefulWidget {
  const PrivateChatView({
    required this.receiverId,
    required this.productId,
    this.partnerName,
    this.partnerAvatar,
    this.existingChatId,
    super.key,
  });

  final int receiverId;
  final int productId;
  final String? partnerName;
  final String? partnerAvatar;
  /// If set, skip startPrivateChat and open this chat directly by ID.
  final int? existingChatId;

  @override
  State<PrivateChatView> createState() => _PrivateChatViewState();
}

class _PrivateChatViewState extends State<PrivateChatView> {
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  String _formatChatTime(String? dateStr) {
    if (dateStr == null) return '';
    try {
      final date = DateTime.parse(dateStr).toLocal();
      return DateFormat('hh:mm a').format(date);
    } catch (_) {
      return '';
    }
  }

  Widget _buildAvatar(String? avatar) {
    if (avatar != null && avatar.isNotEmpty) {
      final url = avatar.startsWith('http')
          ? avatar
          : '${ApiConstants.imageUrl}$avatar';
      return ClipOval(
        child: CachedNetworkImage(
          imageUrl: url,
          width: 36.w,
          height: 36.w,
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(
            width: 36.w,
            height: 36.w,
            color: AppColors.grey.shade200,
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
          errorWidget: (context, url, error) => Container(
            width: 36.w,
            height: 36.w,
            color: AppColors.grey.shade200,
            child: Icon(
              Icons.person,
              size: 20.w,
              color: AppColors.grey.shade400,
            ),
          ),
        ),
      );
    }
    return Container(
      width: 36.w,
      height: 36.w,
      decoration: BoxDecoration(
        color: AppColors.grey.shade200,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.person, size: 20.w, color: AppColors.grey.shade400),
    );
  }

  Widget _buildMessageAvatar(String? avatar) {
    final size = 28.w;
    if (avatar != null && avatar.isNotEmpty) {
      final url = avatar.startsWith('http')
          ? avatar
          : '${ApiConstants.imageUrl}$avatar';
      return ClipOval(
        child: CachedNetworkImage(
          imageUrl: url,
          width: size,
          height: size,
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(
            width: size,
            height: size,
            color: AppColors.grey.shade200,
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 1.5),
            ),
          ),
          errorWidget: (context, url, error) => Container(
            width: size,
            height: size,
            color: AppColors.grey.shade200,
            child: Icon(
              Icons.person,
              size: 16.w,
              color: AppColors.grey.shade400,
            ),
          ),
        ),
      );
    }
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.grey.shade200,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.person, size: 16.w, color: AppColors.grey.shade400),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = context.watch<UserCubit>().state.maybeWhen(
      loaded: (user) => user.id,
      orElse: () => null,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0.5,
        titleSpacing: 0,
        leadingWidth: 50.w,
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Transform.flip(
            flipX: Directionality.of(context) == TextDirection.ltr,
            child: Padding(
              padding: EdgeInsets.all(8.r),
              child: SvgPicture.asset(
                'assets/svgs/navigate_back.svg',
                width: 45.w,
                height: 45.h,
              ),
            ),
          ),
        ),
        title: BlocBuilder<ChatCubit, ChatState>(
          builder: (context, state) {
            String titleName = widget.partnerName ?? '';
            String? avatarUrl = widget.partnerAvatar;

            if (state is ChatSuccess) {
              final room = state.chatRoom;
              // Detect who is the other user
              final otherUser = room.userOne?.id == currentUserId
                  ? room.userTwo
                  : room.userOne;
              if (otherUser != null) {
                titleName = otherUser.fullName.isNotEmpty
                    ? otherUser.fullName
                    : titleName;
                avatarUrl = otherUser.avatar ?? avatarUrl;
              }
            }

            return Row(
              children: [
                _buildAvatar(avatarUrl),
                wGap10,
                Expanded(
                  child: Text(
                    titleName,
                    style: CustomTextStyle.kTextStyleF16.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      body: BlocConsumer<ChatCubit, ChatState>(
        listener: (context, state) {
          if (state is ChatSuccess && state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error!)),
            );
          }
        },
        builder: (context, state) {
          if (state is ChatLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is ChatError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 48.w, color: Colors.red),
                  hGap10,
                  Text(
                    state.message,
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      color: AppColors.grey,
                    ),
                  ),
                  hGap10,
                  ElevatedButton(
                    onPressed: () {
                      context.read<ChatCubit>().initializeChat(
                        widget.receiverId,
                        widget.productId,
                      );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (state is ChatSuccess) {
            final messages = state.messages;
            final reversedMessages = messages.reversed.toList();
            final room = state.chatRoom;
            final otherUser = room.userOne?.id == currentUserId
                ? room.userTwo
                : room.userOne;
            final partnerAvatarUrl = otherUser?.avatar ?? widget.partnerAvatar;

            return Column(
              children: [
                Expanded(
                  child: ColoredBox(
                    color: const Color(0xFFF5F7FB),
                    child: GestureDetector(
                      onTap: () => FocusScope.of(context).unfocus(),
                      child: reversedMessages.isEmpty
                          ? Center(
                              child: Text(
                                context.tr.leave_your_message,
                                style: CustomTextStyle.kTextStyleF14.copyWith(
                                  color: AppColors.grey,
                                ),
                              ),
                            )
                          : ListView.builder(
                              reverse: true,
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 10.h,
                              ),
                              itemCount: reversedMessages.length,
                              itemBuilder: (context, index) {
                                final message = reversedMessages[index];
                                final isMe = message.senderId == currentUserId;

                                return Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(vertical: 4.h),
                                    child: Row(
                                      mainAxisAlignment: isMe
                                          ? MainAxisAlignment.end
                                          : MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        if (!isMe) ...[
                                          _buildMessageAvatar(partnerAvatarUrl),
                                          wGap8,
                                        ],
                                        Flexible(
                                          child: IntrinsicWidth(
                                            child: Container(
                                              constraints: BoxConstraints(
                                                maxWidth: 0.7.sw,
                                              ),
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 14.w,
                                                vertical: 10.h,
                                              ),
                                              decoration: BoxDecoration(
                                                color: isMe
                                                    ? AppColors.primaryBlue
                                                    : Colors.white,
                                                border: isMe
                                                    ? null
                                                    : Border.all(
                                                        color:
                                                            AppColors.grey.shade200,
                                                        width: 0.8,
                                                      ),
                                                borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(16.r),
                                                  topRight: Radius.circular(16.r),
                                                  bottomLeft: isMe
                                                      ? Radius.circular(16.r)
                                                      : Radius.circular(4.r),
                                                  bottomRight: isMe
                                                      ? Radius.circular(4.r)
                                                      : Radius.circular(16.r),
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: isMe
                                                        ? AppColors.primaryBlue
                                                              .withValues(
                                                                alpha: 0.12,
                                                              )
                                                        : Colors.black.withValues(
                                                            alpha: 0.02,
                                                          ),
                                                    offset: const Offset(0, 3),
                                                    blurRadius: 6,
                                                  ),
                                                ],
                                              ),
                                              child: Directionality(
                                                textDirection: Directionality.of(context),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Text(
                                                      message.message ?? '',
                                                      style: CustomTextStyle
                                                          .kTextStyleF14
                                                          .copyWith(
                                                            color: isMe
                                                                ? Colors.white
                                                                : Colors.black87,
                                                            height: 1.3,
                                                          ),
                                                    ),
                                                    SizedBox(height: 4.h),
                                                    Align(
                                                      alignment: Alignment.centerRight,
                                                      child: Row(
                                                        mainAxisSize: MainAxisSize.min,
                                                        children: [
                                                          Text(
                                                            _formatChatTime(
                                                              message.createdAt,
                                                            ),
                                                            style: TextStyle(
                                                              fontSize: 8.5.sp,
                                                              color: isMe
                                                                  ? Colors.white
                                                                        .withValues(
                                                                          alpha: 0.7,
                                                                        )
                                                                  : AppColors
                                                                        .grey
                                                                        .shade500,
                                                            ),
                                                          ),
                                                          if (isMe) ...[
                                                            SizedBox(width: 4.w),
                                                            Icon(
                                                              message.readStatus
                                                                  ? Icons.done_all
                                                                  : Icons.done,
                                                              size: 11.sp,
                                                              color: message.readStatus
                                                                  ? const Color(
                                                                      0xFF4FC3F7,
                                                                    )
                                                                  : Colors.white
                                                                        .withValues(
                                                                          alpha: 0.7,
                                                                        ),
                                                            ),
                                                          ],
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ),
                ),
                if (state.isSending)
                  Container(
                    color: const Color(0xFFF5F7FB),
                    padding: EdgeInsets.symmetric(vertical: 4.h),
                    child: Center(
                      child: SizedBox(
                        height: 14.h,
                        width: 14.w,
                        child: const CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  ),
                _buildInputBar(context, state.chatRoom.id),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildInputBar(BuildContext context, int? chatId) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            offset: const Offset(0, -3),
            blurRadius: 10,
          ),
        ],
      ),
      padding: EdgeInsets.only(
        left: 12.w,
        right: 12.w,
        top: 8.h,
        bottom: 8.h + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        top: false,
        bottom: true,
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F2F7),
                  borderRadius: BorderRadius.circular(24.r),
                  border: Border.all(
                    color: AppColors.grey.shade200,
                    width: 0.8,
                  ),
                ),
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        decoration: InputDecoration(
                          hintText: context.tr.leave_your_message,
                          hintStyle: TextStyle(
                            color: AppColors.grey.shade400,
                            fontSize: 13.sp,
                          ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                        ),
                        style: CustomTextStyle.kTextStyleF14.copyWith(
                          color: Colors.black87,
                        ),
                        maxLines: 4,
                        minLines: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            wGap10,
            GestureDetector(
              onTap: () {
                final text = _messageController.text.trim();
                if (text.isNotEmpty && chatId != null) {
                  context.read<ChatCubit>().sendMessage(text);
                  _messageController.clear();
                }
              },
              child: Container(
                width: 44.w,
                height: 44.w,
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryBlue.withValues(alpha: 0.25),
                      offset: const Offset(0, 3),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Center(
                  child: Transform.flip(
                    flipX: Directionality.of(context) == TextDirection.rtl,
                    child: Icon(
                      Icons.send,
                      color: Colors.white,
                      size: 18.sp,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
