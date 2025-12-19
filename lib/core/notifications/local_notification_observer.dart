// import 'package:banking_app/core/notifications/notification_observer.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class LocalNotificationObserver implements NotificationObserver {
//   @override
//   void onNotificationReceived(RemoteMessage message) {
//     FlutterLocalNotificationsPlugin().show(
//       0,
//       message.notification?.title,
//       message.notification?.body,
//       const NotificationDetails(
//         android: AndroidNotificationDetails(
//           'bank_channel',
//           'Bank Notifications',
//           importance: Importance.max,
//         ),
//       ),
//     );
//   }
// }
