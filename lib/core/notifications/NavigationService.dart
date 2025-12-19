import 'package:flutter/widgets.dart';

final GlobalKey<NavigatorState> navigatorKey =
    GlobalKey<NavigatorState>();

class NavigationService {
  static Future<dynamic>? pushNamed(
    String routeName, {
    Object? arguments,
  }) {
    return navigatorKey.currentState
        ?.pushNamed(routeName, arguments: arguments);
  }
}
