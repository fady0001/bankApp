import 'package:firebase_messaging/firebase_messaging.dart';
import 'notification_observer.dart';
import 'notification_service.dart';

class FcmService implements NotificationObserver {
  final NotificationService _notificationService;
  FcmService(this._notificationService) {
    _notificationService.attach(this);
  }

  @override
  void onNotificationReceived(RemoteMessage message, {required bool tapped}) {
    // هنا يمكن معالجتها أو تحويلها إلى إشعار محلي
    final data = {
      'title': message.notification?.title,
      'body': message.notification?.body,
      ...message.data,
    };
    _notificationService.showLocalNotification(data);
  }
}
