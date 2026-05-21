import 'package:flutter/material.dart';
import 'package:students_interaction_app/data/models/notification_model.dart';
import 'package:students_interaction_app/domain/repositories/notification_repository.dart';

class MockNotificationRepository implements MockNotificationRepositoryInterface {
  final List<NotificationModel> _notifications = [
    NotificationModel(
      id: 'notif_1',
      title: 'Basic Mathematics',
      description: 'You got A+ today.',
      iconCode: Icons.calculate.codePoint,
      colorHex: 0xffdee2ff,
      grade: 'A+',
      teacherName: 'Kathryn Murphy',
      teacherImage: 'assets/images/profile_4.png',
      subjectName: 'Basic Mathematics',
      time: 'Today, 10:00am',
    ),
    NotificationModel(
      id: 'notif_2',
      title: 'English Grammar',
      description: 'You have unfinished homework.',
      iconCode: Icons.library_books_rounded.codePoint,
      colorHex: 0xffebfffb,
      grade: 'B',
      teacherName: 'Robert Fox',
      teacherImage: 'assets/images/profile_1.png',
      subjectName: 'English Grammar',
      time: 'Today, 11:00am',
    ),
    NotificationModel(
      id: 'notif_3',
      title: 'Science',
      description: 'Congrates! You got A+ yesterday',
      iconCode: Icons.science.codePoint,
      colorHex: 0xfffef7e4,
      grade: 'A+',
      teacherName: 'Eleanor Pena',
      teacherImage: 'assets/images/profile_3.png',
      subjectName: 'Science',
      time: 'Yesterday, 10:00am',
    ),
    NotificationModel(
      id: 'notif_4',
      title: 'World History',
      description: 'You got D+ today',
      iconCode: Icons.change_circle_sharp.codePoint,
      colorHex: 0xfff7f7f7,
      grade: 'D+',
      teacherName: 'Eleanor Pena',
      teacherImage: 'assets/images/profile_3.png',
      subjectName: 'Science',
      time: 'Today, 10:00am',
    ),
  ];

  int _unreadCount = 12;

  @override
  Future<List<NotificationModel>> getNotifications() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _notifications;
  }

  @override
  Future<void> markAllAsRead() async {
    await Future.delayed(const Duration(milliseconds: 50));
    _unreadCount = 0;
  }

  @override
  Future<int> getUnreadCount() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return _unreadCount;
  }
}

// Ensure interface compatibility
abstract class MockNotificationRepositoryInterface extends NotificationRepository {}
