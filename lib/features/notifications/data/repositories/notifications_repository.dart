import 'package:injectable/injectable.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/notifications/data/models/get_notifications_response_model.dart';

@injectable
class NotificationsRepository {
  const NotificationsRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<GetNotificationsResponseModel> getAllNotifications() {
    return _apiClient.getAllNotifications();
  }

  // The unread-count response shape isn't documented, so read it
  // defensively instead of binding to one exact key name.
  Future<int> getUnreadCount() async {
    final response = await _apiClient.getUnreadNotificationsCount();
    return _extractCount(response);
  }

  Future<void> markAllRead() {
    return _apiClient.markAllNotificationsRead();
  }

  int _extractCount(dynamic response) {
    if (response is int) return response;
    if (response is Map) {
      final data = response['data'];
      if (data is int) return data;
      if (data is Map) {
        final nested =
            data['unread_count'] ?? data['count'] ?? data['total'];
        if (nested is int) return nested;
        if (nested != null) return int.tryParse(nested.toString()) ?? 0;
      }
      final direct =
          response['unread_count'] ?? response['count'] ?? response['total'];
      if (direct is int) return direct;
      if (direct != null) return int.tryParse(direct.toString()) ?? 0;
    }
    return 0;
  }
}
