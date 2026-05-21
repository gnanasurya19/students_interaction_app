import 'package:students_interaction_app/data/models/notification_model.dart';

abstract class NotificationRepository {
  Future<List<NotificationModel>> getNotifications();
  Future<void> markAllAsRead();
  Future<int> getUnreadCount();
}
