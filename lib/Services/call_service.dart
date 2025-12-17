import 'dart:async';
import 'dart:convert';

import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import '../constants/session_manager.dart';
import 'agora_service.dart';
import 'api_service.dart';

class CallResultWithStatus {
  final String message;
  final bool success;
  final Map<String, dynamic>? callData;

  CallResultWithStatus({
    required this.message,
    required this.success,
    this.callData,
  });
}

class CallService {
  final currentUser = SessionManager().user;
  final AgoraService agoraService = AgoraService.instance;

  CallService._privateConstructor();

  static final CallService instance = CallService._privateConstructor();
  String? _currentChannelName;

  Future<CallResultWithStatus> initiateCall(int memberId) async {
    final currentUser = SessionManager().user;
    if (currentUser == null) {
      return CallResultWithStatus(message: "No user found", success: false);
    }

    // Check minutes balance
    if (currentUser.balanceMinutes! <= 0) {
      return CallResultWithStatus(
        message: "Insufficient balance minutes",
        success: false,
      );
    }

    try {
      final response = await ApiService.addCall(
        callerId: currentUser.memberId,
        calleeId: memberId,
      );
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final callData = responseBody['data'] as Map<String, dynamic>;
        final callId = responseBody['data']['callId'] as int;
        final token = responseBody['data']['agoraToken'] as String;
        final channelName = responseBody['data']['channelName'] as String;
        final uid = responseBody['data']['uid'];
        _currentChannelName = channelName;
        // Join channel
        await SessionManager().setCallId(callId: callId.toString());
        await agoraService.initializeAgora();
        await agoraService.joinCall(channelName, token, uid);

        return CallResultWithStatus(
          message: "Ringing",
          success: true,
          callData: callData,
        );
      } else {
        final responseBody = jsonDecode(response.body);
        return CallResultWithStatus(
          message: responseBody['message'],
          success: false,
        );
      }
    } catch (e) {
      return CallResultWithStatus(message: e.toString(), success: false);
    }
  }

  Future<CallResultWithStatus> endCall({
    required int memberId,
    String? reason,
    required int callId,
    bool autoCancel = false,
  }) async {
    try {
      await agoraService.leaveCall();
      final response = await ApiService.endCall(
        memberId: memberId,
        callId: callId,
        autoCancel: autoCancel,
      );
      if (response.statusCode == 200) {
        FlutterCallkitIncoming.endCall(_currentChannelName!);
        return CallResultWithStatus(
          message: reason ?? "Call Ended",
          success: true,
        );
      } else {
        return CallResultWithStatus(message: "Error", success: false);
      }
    } catch (error) {
      return CallResultWithStatus(message: "Error", success: false);
    }
  }

  Future<void> toggleMute() async {
    await agoraService.toggleMute();
    if (_currentChannelName != null) {
      FlutterCallkitIncoming.muteCall(
        _currentChannelName!,
        isMuted: agoraService.isMuted,
      );
    }
  }

  Future<void> toggleSpeaker() async {
    await agoraService.toggleSpeaker();
  }

  Future<void> toggleBluetooth() async {
    await agoraService.toggleBluetoothRouting();
  }

  Future<void> acceptCall({
    required String token,
    required String channelName,
    required int uid,
  }) async {
    await agoraService.initializeAgora();
    await agoraService.acceptCall(token, channelName, uid);
  }

  Future<void> rejectCall({required String callId}) async {
    await FlutterCallkitIncoming.endCall(callId);
    await agoraService.rejectCall();
  }

  Future<void> cancelCall() async {
    await agoraService.cancelCall();
  }

  void notifyMissedCall() {
    agoraService.notifyMissedCall();
  }

  void notifyCallRejected() {
    agoraService.notifyCallRejected();
  }
}
