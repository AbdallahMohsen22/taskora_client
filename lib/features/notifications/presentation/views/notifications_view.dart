import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/notifications/data/models/get_notifications_response_model.dart';
import 'package:taskora/features/notifications/presentation/cubits/notifications_cubit.dart';
import 'package:taskora/features/notifications/presentation/cubits/notifications_state.dart';
import 'package:taskora/features/notifications/presentation/cubits/unread_count_cubit.dart';
import 'package:toastification/toastification.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  @override
  void initState() {
    super.initState();
    _loadAndMarkAllRead();
  }

  // Opening the list is treated as "seen": load it, then mark everything
  // read (both on the backend and in the already-fetched list so items
  // stop showing as unread right away instead of only after a refetch),
  // then clear the app bar badge.
  Future<void> _loadAndMarkAllRead() async {
    await context.read<NotificationsCubit>().loadNotifications();
    if (!mounted) return;
    await context.read<NotificationsCubit>().markAllRead();
    if (!mounted) return;
    di<UnreadCountCubit>().reset();
  }

  Future<void> _onMarkAllReadTap() async {
    final success = await context.read<NotificationsCubit>().markAllRead();
    if (!mounted) return;
    if (success) {
      di<UnreadCountCubit>().reset();
    } else {
      context.defaultSnackBar(
        title: context.tr.error,
        description: 'Failed to mark notifications as read',
        type: ToastificationType.error,
      );
    }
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

  IconData _iconFor(String kind) {
    switch (kind) {
      case 'OrderCreatedNotification':
        return Icons.receipt_long_rounded;
      case 'GiftReceivedNotification':
        return Icons.card_giftcard_rounded;
      case 'TechnicianSetOrderPriceNotification':
        return Icons.price_change_rounded;
      case 'OrderStatusChangedNotification':
        return Icons.sync_alt_rounded;
      case 'NewProductCommentNotification':
        return Icons.comment_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }

  void _onTapNotification(NotificationItem item) {
    final orderId = item.data?.orderId;
    if (orderId != null) {
      // ThirdStepBookingView (registered under both Routes.orderDetails and
      // Routes.thirdStepBooking) reads the id out of a Map, not a bare value.
      context.pushNamed(
        Routes.thirdStepBooking,
        arguments: {'orderId': orderId},
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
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
        title: Text(
          context.tr.notifications,
          style: CustomTextStyle.kTextStyleF18.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryBlue,
          ),
        ),
        actions: [
          BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (context, state) {
              final hasUnread =
                  state is NotificationsLoaded &&
                  state.notifications.any((item) => !item.isRead);
              if (!hasUnread) return const SizedBox.shrink();
              return TextButton.icon(
                onPressed: _onMarkAllReadTap,
                icon: Icon(
                  Icons.done_all_rounded,
                  size: 18.sp,
                  color: AppColors.primaryBlue,
                ),
                label: Text(
                  'Mark all read',
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, state) {
          if (state is NotificationsLoading || state is NotificationsInitial) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryBlue),
            );
          }
          if (state is NotificationsError) {
            return _buildError(context, state.message);
          }
          if (state is NotificationsLoaded) {
            if (state.notifications.isEmpty) {
              return _buildEmpty(context);
            }
            return _buildList(context, state.notifications);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildList(BuildContext context, List<NotificationItem> items) {
    return RefreshIndicator(
      color: AppColors.primaryBlue,
      onRefresh: () => context.read<NotificationsCubit>().refresh(),
      child: ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        itemCount: items.length,
        separatorBuilder: (_, __) => Divider(
          height: 1,
          indent: 76.w,
          color: AppColors.grey.shade100,
        ),
        itemBuilder: (context, index) => _buildTile(context, items[index]),
      ),
    );
  }

  Widget _buildTile(BuildContext context, NotificationItem item) {
    final title = item.data?.title ?? context.tr.notifications;
    final message = item.data?.message ?? '';
    final hasUnread = !item.isRead;

    return InkWell(
      onTap: () => _onTapNotification(item),
      child: Container(
        color: hasUnread
            ? AppColors.primaryBlue.withValues(alpha: 0.03)
            : Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44.w,
              height: 44.w,
              decoration: BoxDecoration(
                color: AppColors.primaryBlue.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _iconFor(item.kind),
                size: 22.sp,
                color: AppColors.primaryBlue,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: CustomTextStyle.kTextStyleF14.copyWith(
                            fontWeight: hasUnread
                                ? FontWeight.w700
                                : FontWeight.w600,
                            color: Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        _formatTime(item.createdAt),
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
                  if (message.isNotEmpty) ...[
                    SizedBox(height: 4.h),
                    Text(
                      message,
                      style: TextStyle(
                        fontSize: 12.5.sp,
                        color: hasUnread
                            ? Colors.black87
                            : AppColors.grey.shade500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            if (hasUnread) ...[
              SizedBox(width: 8.w),
              Container(
                width: 8.w,
                height: 8.w,
                margin: EdgeInsets.only(top: 4.h),
                decoration: const BoxDecoration(
                  color: AppColors.primaryBlue,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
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
              Icons.notifications_none_rounded,
              size: 48.sp,
              color: AppColors.primaryBlue.withValues(alpha: 0.5),
            ),
          ),
          SizedBox(height: 20.h),
          Text(
            context.tr.No_results_found,
            style: CustomTextStyle.kTextStyleF16.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.black87,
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
            onPressed: () => context.read<NotificationsCubit>().refresh(),
            icon: const Icon(Icons.refresh_rounded),
            label: Text(context.tr.common_ok),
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
