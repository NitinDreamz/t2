// call_model.dart
import '../../constants/constants.dart';

class CallModel {
  final String callId;
  final String channelName;
  final String callerUserId;
  final String calleeUserId;
  final DateTime startTime;
  final DateTime? endTime;
  final int durationInSeconds;
  final bool isVideoCall;
  final CallState status;
  final String? recordingUrl;

  CallModel({
    required this.callId,
    required this.channelName,
    required this.callerUserId,
    required this.calleeUserId,
    required this.startTime,
    this.endTime,
    this.durationInSeconds = 0,
    this.isVideoCall = false,
    required this.status,
    this.recordingUrl,
  });
}


