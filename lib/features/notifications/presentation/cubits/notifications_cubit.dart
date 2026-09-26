import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/notifications/data/repositories/notifications_repository.dart';
import 'package:taskora/features/notifications/presentation/cubits/notifications_state.dart';

@injectable
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit() : super(const NotificationsInitial());

  final NotificationsRepository _notificationsRepository =
      di<NotificationsRepository>();

  Future<void> loadNotifications() async {
    emit(const NotificationsLoading());
    try {
      final response = await _notificationsRepository.getAllNotifications();
      final notifications = response.data?.data ?? [];
      emit(NotificationsLoaded(notifications));
    } catch (e) {
      emit(NotificationsError(e.toString()));
    }
  }

  Future<void> refresh() => loadNotifications();

  // Marks everything read on the backend, then updates the already-loaded
  // list in place instead of doing a full refetch. Returns whether it
  // succeeded so the caller can decide how to react (e.g. reset a badge).
  Future<bool> markAllRead() async {
    final currentState = state;
    if (currentState is! NotificationsLoaded) return false;
    try {
      await _notificationsRepository.markAllRead();
      final updated = currentState.notifications
          .map((item) => item.markAsRead())
          .toList();
      emit(NotificationsLoaded(updated));
      return true;
    } catch (e) {
      return false;
    }
  }
}
