// -------------------------------------------------------------
// MUST be at very top (outside main)
// -------------------------------------------------------------
import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_callkit_incoming/entities/call_event.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:provider/provider.dart';
import 'package:traders_talk/Services/agora_service.dart';
import 'package:traders_talk/Services/api_service.dart';
import 'package:traders_talk/Services/call_service.dart';
import 'package:traders_talk/models/traders_talk_user.dart';
import 'package:traders_talk/repository/auth_repository.dart';
import 'package:traders_talk/routes/app_routes.dart';
import 'package:traders_talk/routes/route_generator.dart';
import 'package:traders_talk/util/permission_manager.dart';
import 'package:traders_talk/util/providers/navigation_provider.dart';

import 'Screens/Call/dialer_screen.dart';
import 'Services/Notification Service/fcm_service.dart';
import 'Services/Notification Service/local_notification_service.dart';
import 'bloc/AuthBloc/auth_bloc.dart';
import 'bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'constants/session_manager.dart';
import 'firebase_options.dart';

// -------------------------------------------------------------
// REAL FIX: Background Handler must be defined ONCE here
// -------------------------------------------------------------
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("📩 Background message received: ${message.messageId}");
}

// -------------------------------------------------------------
// MAIN
// -------------------------------------------------------------
void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      // FIX: Register handler only once here
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

      final sessionManager = SessionManager();
      final AuthRepository authRepository = AuthRepository();
      await listenToCallkitEvents();
      await SessionManager.init();

      final AuthBloc authBloc = AuthBloc(
        sessionManager: sessionManager,
        authRepository: authRepository,
      );

      final FcmService fcmService = FcmService(authBloc: authBloc);

      // FIX: Initialize FCM without re-registering background handler
      await fcmService.initialize();

      await LocalNotificationsService.initialize();

      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        _logError(details.exception, details.stack);
      };

      runApp(
        MultiBlocProvider(
          providers: [
            BlocProvider.value(value: authBloc),
            BlocProvider(
              create: (context) =>
                  DbHandlerBloc(sessionManager: sessionManager),
            ),
          ],
          child: ChangeNotifierProvider(
            create: (context) => NavigationProvider(),
            child: const MyApp(),
          ),
        ),
      );
    },
    (Object error, StackTrace stack) {
      _logError(error, stack);
    },
  );
}

void _logError(Object error, StackTrace? stack) {
  if (kDebugMode) {
    debugPrint("🌐 Caught globally: $error");
    if (stack != null) debugPrint("🔍 Stacktrace:\n$stack");
  }
}

Future<void> listenToCallkitEvents() async {
  AgoraService agoraService = AgoraService.instance;
  Map<String, dynamic> extraData = {};
  TradersTalkUser? targetUser;

  FlutterCallkitIncoming.onEvent.listen((CallEvent? event) async {
    if (event == null) return;

    final String callId = event.body['id'];

    switch (event.event) {
      case Event.actionCallAccept:
        print("ACTION_CALL_ACCEPT triggered");

        void navigateToCallScreen(Map<String, dynamic> body) {
          try {
            final Map<String, dynamic> extraData = convertToSafeMap(
              body['extra'],
            );
            final Map<String, dynamic> memberJson = convertToSafeMap(
              extraData['memberDetails'],
            );

            final TradersTalkUser targetUser = TradersTalkUser.fromJson(
              memberJson,
            );

            navigatorKey.currentState?.push(
              MaterialPageRoute(
                builder: (context) => DialerScreen(
                  isIncomingCall: true,
                  memberId: targetUser.memberId,
                  displayName: targetUser.displayName!,
                  profilePicture: targetUser.profilePicture!,
                  token: extraData['token'],
                  channelName: extraData['ChannelName'],
                  uid: int.parse(extraData['ReceiverUid']),
                  callId: int.parse(extraData["callId"]),
                ),
              ),
            );
          } catch (error) {
            debugPrint("❌ Navigation error: $error");
          }
        }

        final bool hasPermission =
            await PermissionManager.checkCallPermission();

        if (hasPermission) {
          navigateToCallScreen(event.body);
        } else {
          if (await PermissionManager.requestCallPermissions()) {
            navigateToCallScreen(event.body);
          }
        }
        break;

      case Event.actionCallDecline:
        await CallService.instance.rejectCall(callId: callId);
        extraData = convertToSafeMap(event.body['extra']);
        await ApiService.endCall(
          memberId: int.parse(SessionManager().memberId!),
          callId: int.parse(callId),
        );
        break;

      case Event.actionCallTimeout:
        await FlutterCallkitIncoming.endCall(callId);
        break;

      case Event.actionCallEnded:
        await FlutterCallkitIncoming.endCall(callId);
        await agoraService.leaveCall();
        await ApiService.endCall(
          memberId: targetUser!.memberId,
          callId: int.parse(extraData["callId"]),
        );
        break;

      default:
        break;
    }
  });
}

Map<String, dynamic> convertToSafeMap(dynamic data) {
  if (data == null) return {};
  if (data is Map<String, dynamic>) return data;

  final Map<String, dynamic> result = {};
  if (data is Map) {
    data.forEach((key, value) => result[key.toString()] = value);
  }
  return result;
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
SessionManager sessionManager = SessionManager();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.authScreen,
      onGenerateRoute: RouteGenerator.generateRoute,
      navigatorKey: navigatorKey,
    );
  }
}
