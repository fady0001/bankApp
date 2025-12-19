import 'package:firebase_messaging/firebase_messaging.dart';

abstract class NotificationObserver {
  void onNotificationReceived(RemoteMessage message, {required bool tapped});
}
