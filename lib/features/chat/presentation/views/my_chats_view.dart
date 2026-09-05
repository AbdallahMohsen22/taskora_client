import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/chat/data/models/get_my_chats_response_model.dart';
import 'package:taskora/features/chat/presentation/cubits/my_chats_list_cubit.dart';
import 'package:taskora/features/chat/presentation/cubits/my_chats_state.dart';

class MyChatsView extends StatefulWidget {
  const MyChatsView({super.key});

  @override
  State<MyChatsView> createState() => _MyChatsViewState();
}

class _MyChatsViewState extends State<MyChatsView> {
  @override
  void initState() {
    super.initState();
    context.read<MyChatsListCubit>().loadMyChats();
  }

  String _formatTime(String? dateStr) {
    if (dateStr == null) return '';
    try {
      final date = DateTime.parse(dateStr).toLocal();
      final now = DateTime.now();
      if (date.year == now.year &&
          date.month == now.month &&
          date.day == now.day) {
        return DateFormat('hh:mm a').format(date);
      } else if (now.difference(date).inDays < 7) {
        return DateFormat('EEE').format(date);
      } else {
        return DateFormat('dd/MM/yy').format(date);
      }
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: _buildAppBar(context),
      body: BlocBuilder<MyChatsListCubit, MyChatsState>(
        builder: (context, state) {
          if (state is MyChatsLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryBlue),
            );
          }
          if (state is MyChatsError) {
            return _buildError(context, state.message);
          }
          if (state is MyChatsLoaded) {
            if (state.chats.isEmpty) {
              return _buildEmpty(context);
            }
            return _buildChatList(context, state.chats);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      leading: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Container(
          margin: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue.withValues(alpha: 0.06),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18.sp,
            color: AppColors.primaryBlue,
          ),
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.tr.myConversations,
            style: CustomTextStyle.kTextStyleF18.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlue,
            ),
          ),
          BlocBuilder<MyChatsListCubit, MyChatsState>(
            builder: (context, state) {
              if (state is MyChatsLoaded && state.chats.isNotEmpty) {
                final total = state.chats.length;
                return Text(
                  '$total conversation${total != 1 ? 's' : ''}',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: AppColors.grey.shade400,
                    fontWeight: FontWeight.w400,
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      actions: [
        BlocBuilder<MyChatsListCubit, MyChatsState>(
          builder: (context, state) {
            return IconButton(
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: state is MyChatsLoading
                    ? SizedBox(
                        key: const ValueKey('loading'),
                        width: 18.w,
                        height: 18.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primaryBlue,
                        ),
                      )
                    : Icon(
                        key: const ValueKey('refresh'),
                        Icons.refresh_rounded,
                        color: AppColors.primaryBlue,
                        size: 22.sp,
                      ),
              ),
              onPressed: () {
                context.read<MyChatsListCubit>().refresh();
              },
            );
          },
        ),
        SizedBox(width: 4.w),
      ],
    );
  }

  Widget _buildChatList(BuildContext context, List<ChatSummary> chats) {
    return RefreshIndicator(
      color: AppColors.primaryBlue,
      onRefresh: () => context.read<MyChatsListCubit>().refresh(),
      child: ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        itemCount: chats.length,
        separatorBuilder: (_, __) => Divider(
          height: 1,
          indent: 80.w,
          color: AppColors.grey.shade100,
        ),
        itemBuilder: (context, index) {
          final chat = chats[index];
          return _buildChatTile(context, chat);
        },
      ),
    );
  }

  Widget _buildChatTile(BuildContext context, ChatSummary chat) {
    final otherUser = chat.otherUser;
    final lastMessage = chat.lastMessage;
    final unreadCount = chat.unreadCount ?? 0;
    final hasUnread = unreadCount > 0;

    final currentUserId = context.watch<UserCubit>().state.maybeWhen(
      loaded: (user) => user.id,
      orElse: () => null,
    );

    final isLastMessageMine = lastMessage?.senderId == currentUserId;

    return InkWell(
      onTap: () async {
        if (chat.id == null || otherUser?.id == null) return;
        await Navigator.of(context).pushNamed(
          Routes.privateChat,
          arguments: {
            'receiverId': otherUser!.id!,
            'productId': chat.product?.id ?? 0,
            'partnerName': otherUser.fullName.isNotEmpty
                ? otherUser.fullName
                : 'User',
            'partnerAvatar': otherUser.avatar,
            'existingChatId': chat.id,
          },
        );
        // Sending a message inside the chat updates that room's last
        // message/unread count/ordering, so refetch the list on return
        // instead of leaving this screen showing pre-chat data.
        if (context.mounted) {
          context.read<MyChatsListCubit>().refresh();
        }
      },
      child: Container(
        color: hasUnread
            ? AppColors.primaryBlue.withValues(alpha: 0.03)
            : Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Avatar
            _buildAvatar(otherUser?.avatar, hasUnread),
            SizedBox(width: 12.w),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          otherUser?.fullName.isNotEmpty == true
                              ? otherUser!.fullName
                              : 'User',
                          style: CustomTextStyle.kTextStyleF16.copyWith(
                            fontWeight: hasUnread
                                ? FontWeight.w700
                                : FontWeight.w600,
                            color: Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        _formatTime(chat.updatedAt ?? lastMessage?.createdAt),
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: hasUnread
                              ? AppColors.primaryBlue
                              : AppColors.grey.shade400,
                          fontWeight: hasUnread
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  // Product badge
                  if (chat.product?.title != null &&
                      chat.product!.title!.isNotEmpty) ...[
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        chat.product!.title!,
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: AppColors.primaryBlue,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(height: 4.h),
                  ],
                  Row(
                    children: [
                      if (isLastMessageMine) ...[
                        Icon(
                          lastMessage?.readStatus == true
                              ? Icons.done_all_rounded
                              : Icons.done_rounded,
                          size: 13.sp,
                          color: lastMessage?.readStatus == true
                              ? AppColors.primaryBlue
                              : AppColors.grey.shade400,
                        ),
                        SizedBox(width: 3.w),
                      ],
                      Expanded(
                        child: Text(
                          lastMessage?.message ?? 'No messages yet',
                          style: TextStyle(
                            fontSize: 12.5.sp,
                            color: hasUnread
                                ? Colors.black87
                                : AppColors.grey.shade500,
                            fontWeight: hasUnread
                                ? FontWeight.w500
                                : FontWeight.w400,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (hasUnread) ...[
                        SizedBox(width: 8.w),
                        Container(
                          constraints: BoxConstraints(
                            minWidth: 20.w,
                            minHeight: 20.w,
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          decoration: BoxDecoration(
                            color: AppColors.primaryBlue,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            unreadCount > 99 ? '99+' : '$unreadCount',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(String? avatarPath, bool hasUnread) {
    final size = 50.w;
    Widget avatarWidget;

    if (avatarPath != null && avatarPath.isNotEmpty) {
      final url = avatarPath.startsWith('http')
          ? avatarPath
          : '${ApiConstants.imageUrl}$avatarPath';
      avatarWidget = CachedNetworkImage(
        imageUrl: url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          width: size,
          height: size,
          color: AppColors.grey.shade200,
          child: Center(
            child: CircularProgressIndicator(
              strokeWidth: 1.5,
              color: AppColors.primaryBlue.withValues(alpha: 0.4),
            ),
          ),
        ),
        errorWidget: (context, url, error) => _defaultAvatar(size),
      );
    } else {
      avatarWidget = _defaultAvatar(size);
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: hasUnread
            ? Border.all(color: AppColors.primaryBlue, width: 2)
            : null,
      ),
      child: ClipOval(child: avatarWidget),
    );
  }

  Widget _defaultAvatar(double size) {
    return Container(
      width: size,
      height: size,
      color: AppColors.primaryBlue.withValues(alpha: 0.1),
      child: Icon(
        Icons.person_rounded,
        size: size * 0.5,
        color: AppColors.primaryBlue.withValues(alpha: 0.5),
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100.w,
            height: 100.w,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.chat_bubble_outline_rounded,
              size: 48.sp,
              color: AppColors.primaryBlue.withValues(alpha: 0.5),
            ),
          ),
          SizedBox(height: 20.h),
          Text(
            'No Conversations Yet',
            style: CustomTextStyle.kTextStyleF18.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Start a conversation by contacting\nan advertiser or service provider.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.grey.shade500,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.wifi_off_rounded,
            size: 56.sp,
            color: AppColors.grey.shade300,
          ),
          SizedBox(height: 16.h),
          Text(
            'Could not load conversations',
            style: CustomTextStyle.kTextStyleF16.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.grey.shade400,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 20.h),
          ElevatedButton.icon(
            onPressed: () => context.read<MyChatsListCubit>().refresh(),
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Try Again'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
