import 'package:firebase_messaging/firebase_messaging.dart';
import 'notification_observer.dart';
import 'notification_service.dart';

class ConcreteObserver implements NotificationObserver {
  final ConcreteNotificationObservable _notificationService;
  ConcreteObserver(this._notificationService) {
    _notificationService.attach(this);
  }

  // React to received notification
  @override
  void onNotificationReceived(RemoteMessage message, {required bool tapped}) {
    final data = {
      'title': message.notification?.title,
      'body': message.notification?.body,
      ...message.data,
    };
    _notificationService.showLocalNotification(data);
  }
}
