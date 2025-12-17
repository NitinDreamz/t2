import 'package:equatable/equatable.dart';
import 'package:traders_talk/models/traders_talk_user.dart';

import '../../constants/constants.dart';

class AuthState extends Equatable{
  final AuthStatus status;
  final String? responseMessage;
  final String? otp;
  final String? mobileNo;
  final String? memberId;
  final bool? isAlreadyRegistered;
  final TradersTalkUser? user;
  const AuthState({
    this.status = AuthStatus.initial,
    this.responseMessage,
    this.memberId,
    this.otp,
    this.mobileNo,
    this.isAlreadyRegistered,
    this.user,
  });

  AuthState copyWith({
    AuthStatus? authStatus,
    String? responseMessage,
    String? memberId,
    String? otp,
    String? mobileNo,
    bool? isAlreadyRegistered,
    TradersTalkUser? user,
}){
    return AuthState(
      status: authStatus ?? status,
      responseMessage: responseMessage ?? this.responseMessage,
      memberId: memberId ?? this.memberId,
      otp: otp ?? this.otp,
      isAlreadyRegistered: isAlreadyRegistered ?? this.isAlreadyRegistered,
      mobileNo: mobileNo ?? this.mobileNo,
      user:user?? this.user,
    );
  }

  @override
  List<Object?> get props => [
    status,
    responseMessage,
    memberId,
    otp,
    isAlreadyRegistered,
    mobileNo,
    user,
  ];
}