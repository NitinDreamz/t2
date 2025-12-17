import 'package:flutter/material.dart';
import 'package:traders_talk/Screens/Auth/verify_otp_screen.dart';
import 'package:traders_talk/Screens/Call/dialer_screen.dart';
import 'package:traders_talk/Screens/Profile/change_profile_photo_avatar.dart';
import 'package:traders_talk/Screens/Profile/my_account_screen.dart';
import 'package:traders_talk/Screens/Profile/profile_screen.dart';
import 'package:traders_talk/Screens/Profile/report_list_screen.dart';
import 'package:traders_talk/Screens/Profile/setting_screen.dart';
import 'package:traders_talk/Screens/Profile/register_profile_screen.dart';
import 'package:traders_talk/Screens/Recharge/payment_screen.dart';
import 'package:traders_talk/Screens/Call/call_screen.dart';
import 'package:traders_talk/Screens/change_mood_screen.dart';
import 'package:traders_talk/Screens/screens.dart';
import 'package:traders_talk/Screens/start_calling_screen.dart';
import '../Screens/Call/incoming_call_screen.dart';
import '../Screens/Profile/gender_screen.dart';
import '../Screens/Profile/profile_update_screen.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.authScreen:
        return customPageRoute(const AuthScreen());
      case AppRoutes.verifyOTPScreen:
        final mobileNo = settings.arguments as String;
        return customPageRoute(VerifyOtpScreen(mobileNo: mobileNo));
      case AppRoutes.mainScreen:
        return customPageRoute(const MainScreen());
      case AppRoutes.callScreen:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        final int memberId = args[0];
        final String displayName = args[1];
        final String language = args[2];
        final String stateName = args[3];
        final String image = args[4];
        return customPageRoute(
          CallScreen(
            memberId: memberId,
            displayName: displayName,
            language: language,
            stateName: stateName,
            image: image,
          ),
        );
      case AppRoutes.incomingCallScreen:
        return customPageRoute(const IncomingCallScreen());
      case AppRoutes.startCallingScreen:
        return customPageRoute(StartCallingScreen());
      case AppRoutes.profileScreen:
        return customPageRoute(ProfileScreen());
      case AppRoutes.accountScreen:
        return customPageRoute(MyAccountScreen());
      case AppRoutes.settingScreen:
        return customPageRoute(SettingScreen());
      case AppRoutes.genderScreen:
        return customPageRoute(GenderScreen());
      case AppRoutes.registerProfileScreen:
        return customPageRoute(RegisterProfileScreen());
      case AppRoutes.profileUpdateScreen:
        return customPageRoute(ProfileUpdateScreen());
      case AppRoutes.changeProfilePhotoAvatar:
        return customPageRoute(ChangeProfilePhotoAvatar());
      case AppRoutes.reportListScreen:
        return customPageRoute(ReportListScreen());
      case AppRoutes.changeMoodScreen:
        return customPageRoute(ChangeMoodScreen());
      case AppRoutes.paymentScreen:
        final List<String> args = settings.arguments as List<String>;
        final String amount = args[0];
        final String coins = args[1];
        return customPageRoute(PaymentScreen(amount: amount, coins: coins));

      case AppRoutes.dialerScreen:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        final int memberId = args[0] as int;
        final String displayName = args[1];
        final String profilePic = args[2];
        final bool isIncomingCall = args[3];
        final String channelName = args[4];
        final int uid = args[5];
        final int callId = args[6];

        return customPageRoute(
          DialerScreen(
            displayName: displayName,
            profilePicture: profilePic,
            memberId: memberId,
            isIncomingCall: isIncomingCall,
            channelName: channelName,
            uid: uid,
            callId: callId,
          ),
        );
      default:
        throw Exception('Route not defined: ${settings.name}');
    }
  }

  static Route<String> customPageRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: const Duration(milliseconds: 300),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(-1.0, 0.0);
        const end = Offset.zero;
        final curve = Curves.easeOut;
        final tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));
        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }
}
