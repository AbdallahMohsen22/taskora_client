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
}
