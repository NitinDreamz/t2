import '../../network/file_handler.dart';

abstract class AuthEvent {}

class LoginEvent extends AuthEvent {}

class RegisterUserEvent extends AuthEvent {
  final String mobileNo;
  final String deviceId;

  RegisterUserEvent({required this.mobileNo, required this.deviceId});
}

class GetMemberDetailsEvent extends AuthEvent {
  final String memberId;

  GetMemberDetailsEvent({required this.memberId});
}

class VerifyOTPEvent extends AuthEvent {
  final String mobileNo;
  final String otp;

  VerifyOTPEvent({required this.mobileNo, required this.otp});
}

class CheckAuthenticationStatus extends AuthEvent {}

class UpdateGenderEvent extends AuthEvent {
  final String mobileNo;
  final String gender;

  UpdateGenderEvent({required this.mobileNo, required this.gender});
}

class CompleteProfileEvent extends AuthEvent {
  final String mobileNo;
  final String name;
  final String userName;
  final String birthDate;
  final FileWithStatus? image;
  final String state;
  final String city;

  CompleteProfileEvent({
    required this.mobileNo,
    required this.name,
    required this.userName,
    required this.birthDate,
    this.image,
    required this.state,
    required this.city,
  });
}

class LogoutEvent extends AuthEvent {
  final String mobileNo;
  final int memberId;

  LogoutEvent({required this.mobileNo, required this.memberId});
}

class ForceLogoutEvent extends AuthEvent {}

class SendFCMToken extends AuthEvent {
  final int userId;
  final String fcmToken;

  SendFCMToken({required this.userId, required this.fcmToken});
}
