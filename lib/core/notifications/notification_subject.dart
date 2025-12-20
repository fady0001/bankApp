import 'package:firebase_messaging/firebase_messaging.dart';
import 'notification_observer.dart';

abstract class NotificationObservable {
  void attach(NotificationObserver observer);
  void detach(NotificationObserver observer);
  void notifyObservers(RemoteMessage message, {bool tapped});
}
