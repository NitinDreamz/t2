import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:traders_talk/Services/api_service.dart';
import 'package:traders_talk/Services/call_service.dart';
import 'package:traders_talk/util/ui_helper.dart';
import 'dart:async';
import '../../bloc/AuthBloc/auth_bloc.dart';
import '../../constants/constants.dart';
import '../../constants/session_manager.dart';
import '../../widgets/widgets.dart';

class DialerScreen extends StatefulWidget {
  final int memberId;
  final String profilePicture;
  final String displayName;
  final bool isIncomingCall;
  final String? token;
  final String? channelName;
  final int? uid;
  final int? callId;

  const DialerScreen({
    super.key,
    required this.memberId,
    required this.displayName,
    required this.profilePicture,
    this.isIncomingCall = false,
    this.token,
    this.uid,
    this.callId,
    this.channelName,
  });

  @override
  State<DialerScreen> createState() => _DialerScreenState();
}

class _DialerScreenState extends State<DialerScreen> {
  final CallService _callService = CallService.instance;
  final int memberId = int.parse(SessionManager().memberId!);

  // Call state variables
  bool _isMuted = false;
  bool _isSpeakerOn = false;
  bool _isBluetoothConnected = false;
  bool _callConnected = false;
  String _callStatus = "Calling...";
  String? _callDuration;
  int? _callId;
  Timer? _durationTimer;
  Timer? _balanceCheckTimer;
  int _callStartTime = 0;

  StreamSubscription? _callStateSubscription;
  StreamSubscription? _muteStateSubscription;
  StreamSubscription? _speakerStateSubscription;
  StreamSubscription? _bluetoothStateSubscription;

  // @override
  // void initState() {
  //   _setupAgoraListeners();
  //   super.initState();
  //   if (widget.isIncomingCall) {
  //     setState(() {
  //       _callId = widget.callId;
  //     });
  //     if (widget.token != null) {
  //       _handleIncomingCall(
  //         token: widget.token!,
  //         channelName: widget.channelName!,
  //         uid: widget.uid!,
  //       );
  //     }
  //   } else {
  //     _initiateOutgoingCall();
  //   }
  // }

  @override
  void initState() {
    super.initState();
    _setupAgoraListeners();

    // 🔄 Ensure current audio route is reflected in UI when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final agora = _callService.agoraService;
      _isMuted = agora.isMuted;
      _isSpeakerOn = agora.isSpeakerOn;
      _isBluetoothConnected = agora.isBluetoothActive;
      setState(() {});
      // Also refresh the actual device state to detect connected BT
      await agora.initializeAgora();
    });

    if (widget.isIncomingCall) {
      setState(() {
        _callId = widget.callId;
      });
      if (widget.token != null) {
        _handleIncomingCall(
          token: widget.token!,
          channelName: widget.channelName!,
          uid: widget.uid!,
        );
      }
    } else {
      _initiateOutgoingCall();
    }
  }

  void _setupAgoraListeners() {
    _callStateSubscription = _callService.agoraService.callStateStream.listen((
      CallState state,
    ) {
      debugPrint("📞 UI Listener Received State: $state");
      if (!mounted) return;

      switch (state) {
        case CallState.remoteUserJoined:
          _onCallConnected();
          _startCallTimer();
          break;
        case CallState.connecting:
          setState(() {
            _callStatus = "Connecting...";
          });
          break;
        case CallState.connected:
          setState(() {
            _callStatus = "Ringing...";
          });
          break;
        case CallState.disconnected:
          FlutterCallkitIncoming.endCall(_callId.toString());
          _endCall(reason: 'Call Ended', callId: _callId!, memberId: memberId);
          // if (mounted) {
          //   Navigator.pop(context);
          // }
          break;
        case CallState.cancelled:
          if (mounted) {
            Navigator.pop(context);
          }
        case CallState.failed:
          setState(() {
            _callStatus = "Call Failed";
          });
          FlutterCallkitIncoming.endCall(_callId.toString());
          _endCall(reason: 'Call Failed', callId: _callId!, memberId: memberId);
          break;
        case CallState.callRejected:
          _endCall(
            reason: 'Call Rejected',
            callId: _callId!,
            memberId: memberId,
          );
          if (mounted) {
            Navigator.pop(context);
          }
          break;
        default:
          break;
      }
    });
    _muteStateSubscription = _callService.agoraService.muteStateStream.listen((
      bool isMuted,
    ) {
      if (mounted) {
        setState(() {
          _isMuted = isMuted;
        });
      }
    });

    _speakerStateSubscription = _callService.agoraService.speakerStateStream
        .listen((bool isSpeakerOn) {
          if (mounted) {
            setState(() {
              _isSpeakerOn = isSpeakerOn;
            });
          }
        });

    _bluetoothStateSubscription = _callService.agoraService.bluetoothStateStream
        .listen((bool isBluetoothActive) {
          if (mounted) {
            setState(() {
              _isBluetoothConnected = isBluetoothActive;
            });
          }
        });
  }

  Future<void> _initiateOutgoingCall() async {
    try {
      setState(() {
        _callStatus = "Connecting...";
      });

      final currentUser = SessionManager().user;
      if (currentUser == null) {
        _showError("User not logged in");
        return;
      }

      // Check balance before calling
      if (currentUser.balanceMinutes! <= 0) {
        _showError("Insufficient balance minutes");
        return;
      }

      // Initiate call through your backend
      final CallResultWithStatus resultWithStatus = await _callService
          .initiateCall(widget.memberId);

      if (resultWithStatus.success) {
        setState(() {
          _callId = resultWithStatus.callData?['callId'] as int?;
          _callStatus = "Ringing...";
        });
        _startRingingTimeout();
      } else {
        _showError(resultWithStatus.message);
      }
    } catch (e) {
      _showError(e.toString());
    }
  }

  void _handleIncomingCall({
    required String token,
    required String channelName,
    required int uid,
  }) {
    setState(() {
      _callStatus = "Incoming call";
    });
    _acceptCall(token: token, channelName: channelName, uid: uid);
  }

  Future<void> _acceptCall({
    required String token,
    required String channelName,
    required int uid,
  }) async {
    try {
      await ApiService.acceptCall(callId: widget.callId.toString());
      await _callService.acceptCall(
        token: token,
        channelName: channelName,
        uid: uid,
      );
    } catch (e) {
      _showError("Failed to accept call: ${e.toString()}");
    }
  }

  void _onCallConnected() {
    setState(() {
      _callConnected = true;
      _callStatus = "Connected";
      _callStartTime = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    });
    _startCallTimer();
    if (!widget.isIncomingCall) {
      _startBalanceMonitoring();
    }
  }

  void _startCallTimer() {
    _durationTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      final currentTime = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final duration = currentTime - _callStartTime;

      setState(() {
        _callDuration = _formatDuration(duration);
      });
    });
  }

  void _startBalanceMonitoring() {
    _balanceCheckTimer = Timer.periodic(Duration(seconds: 30), (timer) async {
      final currentUser = context.read<AuthBloc>().state.user;
      if (currentUser != null) {
        final elapsedMinutes =
            (DateTime.now().millisecondsSinceEpoch ~/ 1000 - _callStartTime) ~/
            60;

        if (elapsedMinutes >= currentUser.balanceMinutes!) {
          _endCall(
            reason: "Balance exhausted",
            callId: _callId!,
            memberId: memberId,
          );
          timer.cancel();
        }
      }
    });
  }

  void _startRingingTimeout() {
    Timer(Duration(seconds: 30), () {
      if (!_callConnected && mounted) {
        _endCall(
          reason: "No answer",
          callId: _callId!,
          memberId: memberId,
          autoCancel: true,
        );
      }
    });
  }

  String _formatDuration(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}";
  }

  void _toggleMute() async {
    await _callService.toggleMute();
    setState(() {
      _isMuted = _callService.agoraService.isMuted;
    });
  }

  void _toggleSpeaker() async {
    await _callService.toggleSpeaker();
    setState(() {
      _isSpeakerOn = _callService.agoraService.isSpeakerOn;
    });
  }

  void _cancelCall() {
    _callService.cancelCall();
  }

  void _toggleBluetooth() async {
    await _callService.toggleBluetooth();
    setState(() {
      _isBluetoothConnected = _callService.agoraService.isBluetoothActive;
    });
  }

  Future<void> _endCall({
    String? reason,
    required int callId,
    required int memberId,
    bool autoCancel = false,
  }) async {
    try {
      _durationTimer?.cancel();
      _balanceCheckTimer?.cancel();
      CallResultWithStatus resultWithStatus = await _callService.endCall(
        memberId: memberId,
        reason: reason,
        callId: callId,
        autoCancel: autoCancel,
      );
      if (resultWithStatus.success) {
        UiHelper.getMemberDetails();
        UiHelper.getCallHistoryList();
      }
      if (reason != null) {
        UiHelper.showSnackBar(reason);
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error ending call: $e");
      }
    }
  }

  void _showError(String message) {
    UiHelper.showSnackBar(message);
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _durationTimer?.cancel();
    _balanceCheckTimer?.cancel();
    _callStateSubscription?.cancel();
    _muteStateSubscription?.cancel();
    _speakerStateSubscription?.cancel();
    _bluetoothStateSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;

    return SafeArea(
      child: Scaffold(
        backgroundColor: primaryBackgroundColor,
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Stack(
            children: [
              Container(
                alignment: Alignment.bottomCenter,
                height: height,
                width: width,
                child: Container(
                  width: width,
                  height: height * 0.72,
                  clipBehavior: Clip.hardEdge,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    color: primaryContainerColor,
                    shadows: [
                      BoxShadow(
                        color: Color(0x2B000000),
                        blurRadius: 3.90,
                        offset: Offset(0, 4),
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: 24.0,
                      left: 24.0,
                      top: 40.0,
                      bottom: 24.0,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 20.0,
                                bottom: 10,
                              ),
                              child: StyledText(
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                maxlines: 1,
                                textAlign: TextAlign.center,
                                maxWidth: width * 0.78,
                                text: _callConnected
                                    ? _callDuration != null
                                          ? _callDuration.toString()
                                          : ""
                                    : _callStatus,
                              ),
                            ),
                            StyledText(
                              fontSize: 32,
                              fontWeight: FontWeight.w500,
                              maxlines: 1,
                              textAlign: TextAlign.center,
                              maxWidth: width * 0.78,
                              text: widget.displayName,
                            ),
                          ],
                        ),
                        RoundedBorderContainer(
                          backgroundColor: textFiledBackgroundColor,
                          borderRadius: 20,
                          containerWidth: width * 0.78,
                          containerHeight: height * 0.35,
                          child: Column(
                            children: [
                              Expanded(
                                flex: 2,
                                child: GridView(
                                  physics: NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 3,
                                        childAspectRatio: 1,
                                        mainAxisSpacing: 0,
                                        crossAxisSpacing: 0,
                                      ),
                                  children: [
                                    GestureDetector(
                                      onTap: _toggleMute,
                                      child: Icon(
                                        _isMuted ? Icons.mic_off : Icons.mic,
                                        color: _isMuted
                                            ? Colors.red
                                            : primaryButtonColor,
                                        size: 35,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: _toggleSpeaker,
                                      child: Icon(
                                        _isSpeakerOn
                                            ? Icons.volume_up
                                            : Icons.volume_down,
                                        color: _isSpeakerOn
                                            ? Colors.blue
                                            : primaryButtonColor,
                                        size: 35,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: _toggleBluetooth,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.bluetooth_audio,
                                            color: _isBluetoothConnected
                                                ? Colors.blueAccent
                                                : primaryButtonColor,
                                            size: 35,
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            _isBluetoothConnected
                                                ? "Bluetooth"
                                                : "BT Off",
                                            style: TextStyle(
                                              color: _isBluetoothConnected
                                                  ? Colors.blueAccent
                                                  : Colors.grey,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: GestureDetector(
                                  onTap: () {
                                    if (_callConnected) {
                                      _endCall(
                                        callId: _callId!,
                                        memberId: memberId,
                                      );
                                    } else {
                                      _cancelCall();
                                    }
                                  },

                                  child: Container(
                                    height: 60,
                                    width: 60,
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(
                                      Icons.call_end,
                                      color: primaryContainerColor,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Profile picture section
              Positioned(
                top: 100,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RoundedBorderContainer(
                      containerWidth: width * 0.28,
                      containerHeight: height * 0.13,
                      borderRadius: 99,
                      borderColor: primaryButtonColor,
                      borderWidth: 2,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: widget.profilePicture.isNotEmpty
                            ? CachedNetworkImage(
                                width: width * 0.28,
                                height: height * 0.13,
                                errorWidget: (context, url, error) {
                                  return Icon(Icons.error);
                                },
                                placeholder: (context, url) {
                                  return Container(
                                    width: width * 0.28,
                                    alignment: Alignment.center,
                                    child: customProgressIndicator(
                                      visible: true,
                                    ),
                                  );
                                },
                                imageUrl: widget.profilePicture,
                              )
                            : Icon(Icons.person, size: 30),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
