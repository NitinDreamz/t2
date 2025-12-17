import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_callkit_incoming/entities/android_params.dart';
import 'package:flutter_callkit_incoming/entities/call_kit_params.dart';
import 'package:flutter_callkit_incoming/entities/ios_params.dart';
import 'package:flutter_callkit_incoming/entities/notification_params.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:traders_talk/Services/call_service.dart';
import 'package:traders_talk/models/traders_talk_user.dart';
import 'package:traders_talk/util/ui_helper.dart';
import 'package:uuid/uuid.dart';

import '../../bloc/AuthBloc/auth_bloc.dart';
import '../../bloc/AuthBloc/auth_event.dart';
import '../../firebase_options.dart';
import '../../main.dart';
import '../../widgets/styled_text.dart';
import 'local_notification_service.dart';
import 'notification_handler_service.dart';

// A top-level function for the background message handler is required.
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  if (kDebugMode) {
    print("Handling a background message: ${message.messageId}");
  }
  if (message.data['type'] == 'incoming_call') {
    FcmService.showCallkitIncoming(message.data);
  } else if (message.data['type'] == 'blocked') {
    await sessionManager.clearSession();
  }
}

class FcmService {
  final AuthBloc authBloc;

  FcmService({required this.authBloc});

  Future<void> initialize() async {
    await FirebaseMessaging.instance.requestPermission();
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    _setupListeners();
  }

  void _setupListeners() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      if (message.data['type'] == 'blocked') {
        await authBloc.sessionManager.clearSession();
        UiHelper.showCustomAlertDialog(
          title: StyledText(
            text: "You have been blocked by Administrator",
            maxlines: 2,
            lineHeight: 0,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            textAlign: TextAlign.center,
          ),
          buttonText: "Ok",
          onPressed: () {
            Navigator.pop(navigatorKey.currentState!.context);
            authBloc.add(ForceLogoutEvent());
          },
        );
      } else if (message.data['type'] == 'incoming_call') {
        showCallkitIncoming(message.data);
      } else if (message.data['type'] == 'Missed Call') {
        FlutterCallkitIncoming.endCall(message.data['callId']);
        CallService.instance.notifyMissedCall();
      } else if (message.data['type'] == 'Call Rejected') {
        CallService.instance.notifyCallRejected();
      } else {
        LocalNotificationsService.showNotification(
          id: message.hashCode,
          title: message.notification!.title,
          body: message.notification!.body,
          payload: jsonEncode(message.data),
        );
      }
    });

    // --- Listener for when the app is opened from a terminated state ---
    FirebaseMessaging.instance.getInitialMessage().then((
      RemoteMessage? message,
    ) {
      if (message != null) {
        if (kDebugMode) {
          print("App opened from terminated state. Handling tap...");
        }
        NotificationHandlerService.handleNotificationTap(
          jsonEncode(message.data),
          authBloc: authBloc,
        );
      }
    });

    // --- Listener for when the app is opened from a background state ---
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      if (kDebugMode) {
        print("App opened from background. Handling tap...");
      }
      NotificationHandlerService.handleNotificationTap(
        jsonEncode(message.data),
        authBloc: authBloc,
      );
    });
  }

  static Future<void> showCallkitIncoming(Map<String, dynamic> data) async {
    final String memberDetailsString = data['MemberDetails'];
    final Map<String, dynamic> originalJson = jsonDecode(memberDetailsString);
    final TradersTalkUser caller = TradersTalkUser.fromJson(originalJson);
    debugPrint(
      'Incoming call from: ${caller.mobileNo} (ID: ${caller.memberId})',
    );

    final params = CallKitParams(
      id: data['callId'] ?? Uuid().v4(),
      nameCaller: data['Title'] ?? 'Unknown Caller',
      appName: 'Traders Talk',
      handle: 'Incoming Call',
      duration: 30000,
      textAccept: 'Accept',
      textDecline: 'Decline',
      missedCallNotification: NotificationParams(
        showNotification: true,
        isShowCallback: true,
        subtitle: 'Missed call from ${data['Title']}',
      ),
      extra: <String, dynamic>{
        "memberDetails":
            jsonDecode(data['MemberDetails']) as Map<String, dynamic>,
        "token": data['CallerToken'],
        "ChannelName": data['ChannelName'],
        "ReceiverUid": data['ReceiverUid'],
        "callId": data['callId'],
      },
      android: AndroidParams(
        incomingCallNotificationChannelName: data['channelName'],
        isCustomNotification: true,
        isShowLogo: false,
        backgroundColor: '#091C40',
        actionColor: '#4CAF50',
        isShowFullLockedScreen: true,
        isImportant: true,
      ),
      ios: IOSParams(
        iconName: 'CallKitLogo',
        handleType: 'generic',
        supportsVideo: true,
        maximumCallGroups: 2,
        maximumCallsPerCallGroup: 1,
        audioSessionMode: 'videoChat',
        supportsDTMF: true,
        supportsHolding: true,
        supportsGrouping: false,
        supportsUngrouping: false,
      ),
    );

    await FlutterCallkitIncoming.showCallkitIncoming(params);
  }

  // This can be in your main.dart or a dedicated service initialized at startup.
}
