import 'package:banking_app/core/notifications/FcmService.dart';
import 'package:banking_app/core/notifications/notification_cubit.dart';
import 'package:banking_app/core/notifications/notification_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';

import 'banking_app.dart';
import 'core/di/dependency_injection.dart';
import 'core/helpers/constants.dart';
import 'core/helpers/extensions.dart';
import 'core/helpers/sharedpreference.dart';
import 'core/routing/app_router.dart';

Future<void> main() async {

   WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // DI
  await setupGetIt();

  // Notification Service init
  final notificationService = getIt<NotificationService>();
  await notificationService.init();

  // 👤 Auth state
  await _checkIfLoggedInUser();

  runApp(
    OverlaySupport.global(
      child: DevicePreview(
        enabled: !kReleaseMode,
        builder: (_) => BankingApp(
          appRouter: AppRouter(),
          isUserLoggedIn: isLoggedInUser,
        ),
      ),
    ),
  );
}

Future<void> _checkIfLoggedInUser() async {
  final String? userToken = await SharedPrefHelper.getSecuredString(
    SharedPrefKeys.userToken,
  );

  isLoggedInUser = !userToken.isNullOrEmpty();
}
