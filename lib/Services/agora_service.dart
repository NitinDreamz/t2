import 'dart:async';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_audio_output/flutter_audio_output.dart';
import 'package:just_audio/just_audio.dart';
import 'package:permission_handler/permission_handler.dart';

import '../constants/constants.dart';

class AgoraService {
  AgoraService._privateConstructor();

  static final AgoraService instance = AgoraService._privateConstructor();

  RtcEngine? _engine;
  CallState _callState = CallState.idle;
  bool _joined = false;
  bool _muted = false;
  bool _speakerOn = false;
  bool _bluetoothActive = false;

  String? _currentChannelName;
  String? _currentToken;
  int? _currentUserId;

  final AudioPlayer _ringingPlayer = AudioPlayer();
  final _callStateController = StreamController<CallState>.broadcast();
  final _muteStateController = StreamController<bool>.broadcast();
  final _speakerStateController = StreamController<bool>.broadcast();
  final _bluetoothStateController = StreamController<bool>.broadcast();

  Stream<CallState> get callStateStream => _callStateController.stream;

  Stream<bool> get muteStateStream => _muteStateController.stream;

  Stream<bool> get speakerStateStream => _speakerStateController.stream;

  Stream<bool> get bluetoothStateStream => _bluetoothStateController.stream;

  CallState get callState => _callState;

  bool get isJoined => _joined;

  bool get isMuted => _muted;

  bool get isSpeakerOn => _speakerOn;

  bool get isBluetoothActive => _bluetoothActive;

  Future<void> initializeAgora() async {
    try {
      await Permission.microphone.request();

      _engine = createAgoraRtcEngine();
      await _engine!.initialize(
        const RtcEngineContext(
          appId: agoraAppId,
          channelProfile: ChannelProfileType.channelProfileCommunication,
        ),
      );

      await _engine!.enableAudio();
      await _engine!.setAudioProfile(
        profile: AudioProfileType.audioProfileDefault,
        scenario: AudioScenarioType.audioScenarioGameStreaming,
      );
      await _engine!.setDefaultAudioRouteToSpeakerphone(true);

      _setupEventHandlers();
      await _initializeAudioRouting();

      _updateCallState(CallState.idle);
      debugPrint("✅ Agora initialized successfully");
    } catch (e) {
      debugPrint("❌ Init failed: $e");
      _updateCallState(CallState.failed);
    }
  }

  Future<void> _initializeAudioRouting() async {
    try {
      // Real-time listener for audio route changes
      FlutterAudioOutput.setListener(() async {
        await _refreshAudioDevices();
      });

      // Initial device check
      await _refreshAudioDevices();
      debugPrint("🔉 Audio routing initialized");
    } catch (e) {
      debugPrint("⚠️ Failed to initialize audio routing: $e");
    }
  }

  Future<void> _refreshAudioDevices() async {
    try {
      final devices = await FlutterAudioOutput.getAvailableInputs();
      final current = await FlutterAudioOutput.getCurrentOutput();

      final bool isBtConnected = devices.any(
        (d) => d.port == AudioPort.bluetooth,
      );
      final bool isBtActive = current.port == AudioPort.bluetooth;
      final bool isSpeaker = current.port == AudioPort.speaker;

      // Update internal states
      final bool prevBt = _bluetoothActive;
      final bool prevSpk = _speakerOn;

      _bluetoothActive = isBtActive;
      _speakerOn = isSpeaker;

      if (_bluetoothActive != prevBt) {
        _bluetoothStateController.add(_bluetoothActive);
      }
      if (_speakerOn != prevSpk) _speakerStateController.add(_speakerOn);

      if (isBtConnected && !_bluetoothActive && _joined) {
        // Auto switch to Bluetooth when connected during a call
        await _engine!.setEnableSpeakerphone(false);
        await FlutterAudioOutput.changeToBluetooth();
        _bluetoothActive = true;
        _bluetoothStateController.add(true);
        debugPrint("🎧 Auto-switched to Bluetooth (connected mid-call)");
      }

      if (!isBtConnected && _bluetoothActive && _joined) {
        // Auto revert when Bluetooth disconnected
        await _engine!.setEnableSpeakerphone(true);
        await FlutterAudioOutput.changeToSpeaker();
        _bluetoothActive = false;
        _bluetoothStateController.add(false);
        debugPrint("🔊 Auto-switched to Speaker (Bluetooth disconnected)");
      }

      if (kDebugMode) {
        debugPrint(
          "🎧 Devices refreshed | ConnectedBT: $isBtConnected | Active: ${current.name} (${current.port})",
        );
      }
    } catch (e) {
      debugPrint("⚠️ Unable to refresh audio devices: $e");
    }
  }

  void _setupEventHandlers() {
    _engine!.registerEventHandler(
      RtcEngineEventHandler(
        onJoinChannelSuccess: (RtcConnection connection, int elapsed) async {
          _joined = true;
          _currentChannelName = connection.channelId;
          _updateCallState(CallState.connecting);
          await _refreshAudioDevices();
        },
        onUserJoined:
            (RtcConnection connection, int remoteUid, int elapsed) async {
              await stopLocalRinging();
              _updateCallState(CallState.remoteUserJoined);
            },
        onUserOffline:
            (
              RtcConnection connection,
              int remoteUid,
              UserOfflineReasonType reason,
            ) async {
              _updateCallState(CallState.disconnected);
              await stopLocalRinging();
            },
        onLeaveChannel: (RtcConnection connection, RtcStats stats) async {
          _joined = false;
          _updateCallState(CallState.disconnected);
          await stopLocalRinging();
        },
        onAudioDeviceStateChanged:
            (
              String deviceId,
              MediaDeviceType deviceType,
              MediaDeviceStateType deviceState,
            ) {
              _refreshAudioDevices();
            },
        onConnectionStateChanged:
            (
              RtcConnection connection,
              ConnectionStateType state,
              ConnectionChangedReasonType reason,
            ) async {
              if (state == ConnectionStateType.connectionStateConnected) {
                await startLocalRinging();
                _updateCallState(CallState.connected);
                await _refreshAudioDevices();
              } else if (state ==
                  ConnectionStateType.connectionStateDisconnected) {
                _updateCallState(CallState.disconnected);
              } else if (state == ConnectionStateType.connectionStateFailed) {
                _updateCallState(CallState.failed);
              }
            },
        onError: (ErrorCodeType code, String message) async {
          await stopLocalRinging();
          _updateCallState(CallState.failed);
          debugPrint("❌ Agora Error: $code -> $message");
        },
      ),
    );
  }

  void _updateCallState(CallState newState) {
    if (_callState != newState) {
      _callState = newState;
      _callStateController.add(newState);
    }
  }

  Future<void> joinCall(String channelName, String token, int uid) async {
    try {
      _updateCallState(CallState.connecting);
      _currentChannelName = channelName;
      _currentToken = token;
      _currentUserId = uid;

      await _engine!.joinChannel(
        token: token,
        channelId: channelName,
        uid: uid,
        options: const ChannelMediaOptions(
          clientRoleType: ClientRoleType.clientRoleBroadcaster,
          channelProfile: ChannelProfileType.channelProfileCommunication,
          autoSubscribeAudio: true,
          autoSubscribeVideo: false,
          publishMicrophoneTrack: true,
          publishCameraTrack: false,
        ),
      );

      await _engine!.muteLocalAudioStream(false);
      await _refreshAudioDevices();
    } catch (e) {
      _updateCallState(CallState.failed);
      debugPrint("❌ Join failed: $e");
    }
  }

  Future<void> acceptCall(String token, String channelName, int uid) async {
    try {
      _updateCallState(CallState.connecting);
      _currentChannelName = channelName;
      _currentToken = token;
      _currentUserId = uid;

      await _engine!.joinChannel(
        token: token,
        channelId: channelName,
        uid: uid,
        options: const ChannelMediaOptions(
          clientRoleType: ClientRoleType.clientRoleBroadcaster,
          channelProfile: ChannelProfileType.channelProfileCommunication,
          autoSubscribeAudio: true,
          autoSubscribeVideo: false,
          publishMicrophoneTrack: true,
          publishCameraTrack: false,
        ),
      );

      await _engine!.muteLocalAudioStream(false);
      debugPrint("Accepted call successfully");
    } catch (e) {
      debugPrint("Failed to accept call: $e");
      _updateCallState(CallState.failed);
    }
  }

  Future<void> toggleBluetoothRouting() async {
    try {
      if (_bluetoothActive) {
        await _engine!.setEnableSpeakerphone(true);
        _bluetoothActive = false;
        _bluetoothStateController.add(false);
        debugPrint("🔊 Switched to Speaker");
      } else {
        await _engine!.setEnableSpeakerphone(false);
        await FlutterAudioOutput.changeToBluetooth();
        _bluetoothActive = true;
        _bluetoothStateController.add(true);
        debugPrint("🎧 Switched to Bluetooth");
      }
    } catch (e) {
      debugPrint("❌ Error toggling Bluetooth route: $e");
    }
  }

  Future<void> toggleSpeaker() async {
    try {
      _speakerOn = !_speakerOn;
      await _engine!.setEnableSpeakerphone(_speakerOn);
      await _refreshAudioDevices();
      _speakerStateController.add(_speakerOn);
    } catch (e) {
      debugPrint("❌ Toggle speaker failed: $e");
    }
  }

  Future<void> toggleMute() async {
    try {
      _muted = !_muted;
      await _engine!.muteLocalAudioStream(_muted);
      _muteStateController.add(_muted);
    } catch (e) {
      debugPrint("❌ Toggle mute failed: $e");
    }
  }

  bool isInCall() => _joined && _callState == CallState.connected;

  Future<void> dispose() async {
    try {
      if (_joined) await _engine!.leaveChannel();
      await _engine!.release();
      _engine = null;
      _joined = false;
      _callStateController.close();
      _muteStateController.close();
      _speakerStateController.close();
      _bluetoothStateController.close();
      _updateCallState(CallState.idle);
      _currentChannelName = null;
      _currentToken = null;
    } catch (e) {
      debugPrint("❌ Dispose failed: $e");
    }
  }

  Future<void> startLocalRinging() async {
    try {
      await _ringingPlayer.setAsset('assets/audio/ringing.wav');
      _ringingPlayer.setLoopMode(LoopMode.one);
      await _ringingPlayer.play();
      debugPrint('Ringing started');
    } catch (e) {
      debugPrint('Error playing ringing: $e');
    }
  }

  Future<void> stopLocalRinging() async {
    try {
      await _ringingPlayer.stop();
      debugPrint('Ringing stopped');
    } catch (e) {
      debugPrint('Error stopping ringing: $e');
    }
  }

  Future<void> leaveCall() async {
    try {
      if (_joined) {
        await _engine!.leaveChannel();
      }
      _updateCallState(CallState.disconnected);
      _joined = false;
      _currentChannelName = null;
      _currentToken = null;
      debugPrint("Left call");
    } catch (e) {
      debugPrint(" Error leaving call: $e");
    }
  }

  Future<void> rejectCall() async {
    try {
      if (_joined) {
        await _engine!.leaveChannel();
      }
      _updateCallState(CallState.rejected);
      _joined = false;
      _currentChannelName = null;
      _currentToken = null;
      debugPrint("Call rejected");
    } catch (e) {
      debugPrint("Error rejecting call: $e");
    }
  }

  Future<void> cancelCall() async {
    try {
      if (_joined) {
        await _engine!.leaveChannel();
      }
      _updateCallState(CallState.cancelled);
      _joined = false;
      _currentChannelName = null;
      _currentToken = null;
      debugPrint(" Call cancelled");
    } catch (e) {
      debugPrint(" Error cancelling call: $e");
    }
  }

  void notifyCallRejected() {
    _updateCallState(CallState.callRejected);
  }

  void notifyMissedCall() {
    _updateCallState(CallState.missedCall);
  }
}
