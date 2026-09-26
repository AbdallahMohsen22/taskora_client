import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:taskora/features/notifications/data/repositories/notifications_repository.dart';

// A single app-wide count for the notification bell's badge — deliberately
// a plain Cubit<int> rather than a full loading/error state machine, since
// the badge just needs "the last known number" and silently keeps whatever
// it had on a failed refresh.
@lazySingleton
class UnreadCountCubit extends Cubit<int> {
  UnreadCountCubit(this._repository) : super(0);

  final NotificationsRepository _repository;

  Future<void> load() async {
    try {
      final count = await _repository.getUnreadCount();
      emit(count);
    } catch (_) {
      // Keep the last known count on failure.
    }
  }

  void reset() => emit(0);
}
