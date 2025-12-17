import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../bloc/AuthBloc/auth_bloc.dart';
import '../../main.dart';
import '../../screens/screens.dart';

class NotificationHandlerService {
  static void handleNotificationTap(
    String? payload, {
    required AuthBloc authBloc,
  }) {
    if (payload == null) {
      return;
    }

    try {
      final Map<String, dynamic> data = jsonDecode(payload);
      final String? notificationType = data['type'];

      if (navigatorKey.currentState != null) {
        switch (notificationType) {
          case 'force_logout':
            // authBloc.add(ForceLogoutReceived());
            break;
          case 'new_assignment':
            navigatorKey.currentState!.pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const MainScreen()),
              (Route<dynamic> route) => false,
            );
            break;
          default:
            navigatorKey.currentState!.pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const MainScreen()),
              (Route<dynamic> route) => false,
            );
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error while handling notification tap: $e");
      }
    }
  }
}
