import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/Screens/Auth/login_screen.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_event.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_state.dart';
import 'package:traders_talk/util/ui_helper.dart';
import '../../constants/constants.dart';
import '../../main.dart';
import '../../widgets/progress_indicator.dart';
import '../main_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AuthBloc authBloc = context.read<AuthBloc>();
      authBloc.add(CheckAuthenticationStatus());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return BlocListener<AuthBloc, AuthState>(
      child: Container(
        height: height,
        width: width,
        color: Colors.white.withValues(alpha: 0.3),
        alignment: Alignment.center,
        child: customProgressIndicator(visible: true),
      ),
      listener: (context, state) {
        switch (state.status) {
          case AuthStatus.authenticated:
            navigatorKey.currentState?.pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const MainScreen()),
              (route) => false,
            );
            break;
          case AuthStatus.unauthenticated:
            navigatorKey.currentState?.pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (route) => false,
            );
            break;
          case AuthStatus.errorInAuthenticatingUser:
            UiHelper.showSnackBar(state.responseMessage ?? 'Error');
            break;
          default:
            break;
        }
      },
    );
  }
}
