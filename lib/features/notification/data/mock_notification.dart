import 'notification.dart';

final List<Notification> mockNotifications = [
  Notification(
    id: 'notification-001',
    title: 'requestAccepted',
    message: 'guardOnTheWay',
    type: 'request_accepted',
    createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    isRead: false,
  ),
  Notification(
    id: 'notification-002',
    title: 'requestAccepted',
    message: 'guardOnTheWay',
    type: 'request_accepted',
    createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    isRead: true,
  ),
  Notification(
    id: 'notification-003',
    title: 'requestAccepted',
    message: 'guardOnTheWay',
    type: 'request_accepted',
    createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
    isRead: true,
  ),
  Notification(
    id: 'notification-004',
    title: 'requestAccepted',
    message: 'guardOnTheWay',
    type: 'request_accepted',
    createdAt: DateTime(2025, 10, 30, 13, 47),
    isRead: true,
  ),
];
