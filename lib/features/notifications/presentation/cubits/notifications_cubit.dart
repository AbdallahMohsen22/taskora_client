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
      final notifications = response.data ?? [];
      emit(NotificationsLoaded(notifications));
    } catch (e) {
      emit(NotificationsError(e.toString()));
    }
  }

  Future<void> refresh() => loadNotifications();
}
