import 'package:banking_app/core/networking/api_constants.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';
import 'notification_observer.dart';
import 'notification_subject.dart';
import '../networking/dio_factory.dart';

class NotificationService implements NotificationSubject {
  // Singleton
  NotificationService._internal();
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;

  final List<NotificationObserver> _observers = [];

  // Local notifications plugin
  final FlutterLocalNotificationsPlugin localNotifications =
      FlutterLocalNotificationsPlugin();

  // Observer Pattern
  @override
  void attach(NotificationObserver observer) {
    if (!_observers.contains(observer)) _observers.add(observer);
  }

  @override
  void detach(NotificationObserver observer) {
    _observers.remove(observer);
  }

  @override
  void notifyObservers(RemoteMessage message, {bool tapped = false}) {
    for (final observer in _observers) {
      observer.onNotificationReceived(message, tapped: tapped);
    }
  }

  // ------------------------
  // Initialization
  // ------------------------
  Future<void> init() async {
    await _initLocalNotifications();

    // طلب صلاحيات الإشعارات
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // توكين الجهاز
    final token = await FirebaseMessaging.instance.getToken();
    if (token != null) await _saveDeviceToken(token);
  if (token != null) await saveDeviceTokenAfterLogin();
    FirebaseMessaging.instance.onTokenRefresh.listen(_saveDeviceToken);

    // الاستماع للإشعارات
    FirebaseMessaging.onMessage.listen((message) {
      notifyObservers(message, tapped: false);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      notifyObservers(message, tapped: true);
    });
  }

  // ------------------------
  // Local Notifications
  // ------------------------
  Future<void> _initLocalNotifications() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    final DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

    final InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await localNotifications.initialize(initSettings);
  }

  Future<void> showLocalNotification(Map<String, dynamic> data) async {
    final String? title = data['title']?.toString() ?? 'إشعار جديد';
    final String? body = data['body']?.toString() ?? '';

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'default_channel_id',
          'Default Notifications',
          importance: Importance.high,
          priority: Priority.high,
          showWhen: true,
          enableVibration: true,
          playSound: true,
        );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    final int id = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    await localNotifications.show(
      id,
      title,
      body,
      platformDetails,
      payload: null,
    );
  }

  // ------------------------
  // Save token to backend
  // ------------------------
  Future<void> _saveDeviceToken(String token) async {
    try {
      await DioFactory.getDio().post(
        '${ApiConstants.apiBaseUrl}SaveDeviceToken',
        data: {'token': token},
      );
      if (kDebugMode) debugPrint('Device token saved: $token');
    } catch (e) {
      if (kDebugMode) debugPrint('Failed to save device token: $e');
    }
  }

  Future<void> saveDeviceTokenAfterLogin() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token == null) return;

      await DioFactory.getDio().post(
        '${ApiConstants.apiBaseUrl}SaveDeviceToken',
        data: {'token': token},
      );

      if (kDebugMode) {
        debugPrint('Device token saved after login: $token');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Failed to save device token after login: $e');
      }
    }
  }
}
