import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_event.dart';
import 'package:traders_talk/constants/constants.dart';
import 'package:traders_talk/routes/app_routes.dart';
import 'package:traders_talk/widgets/widgets.dart';
import 'package:traders_talk/util/assets.dart';

import '../../bloc/AuthBloc/auth_state.dart';
import '../../constants/session_manager.dart';
import '../../util/ui_helper.dart';
import '../../util/validator.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController mobileController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String? _deviceId;

  Future<void> _initializeAndSetupFCM() async {
    _deviceId = await SessionManager().getDeviceUuid();
    // final fcmToken = await FirebaseMessaging.instance.getToken();
    // final userId = await SessionManager().getUserId();
    // if (fcmToken != null && _deviceId != null && userId != null) {
    //   await _authRepository.sendFCMToken(userId: userId, fcmToken: fcmToken);
    // }
  }

  @override
  void initState() {
    super.initState();
    _initializeAndSetupFCM();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    AuthBloc authBloc = context.read<AuthBloc>();
    return SafeArea(
      child: Scaffold(
        backgroundColor: primaryBackgroundColor,
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state.status == AuthStatus.errorInRegisteringUser) {
              UiHelper.showSnackBar(state.responseMessage ?? 'Error');
            } else if (state.status == AuthStatus.otpSentSuccessfully) {
              Navigator.pushReplacementNamed(
                context,
                AppRoutes.verifyOTPScreen,
                arguments: mobileController.text,
              );
            }
          },
          builder: (context, state) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            child: SizedBox(
              height: height,
              width: width,
              child: Stack(
                children: [
                  Center(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 5,
                            children: [
                              Image.asset(
                                Assets.appIcon,
                                width: 50,
                                height: 50,
                              ),
                              StyledText(
                                text: "Traderstalk",
                                fontSize: 28,
                                fontFamily: poppinsBoldFont,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                                color: primaryTextBlackColor,
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: StyledText(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              maxlines: 2,
                              textAlign: TextAlign.center,
                              maxWidth: width * 0.78,
                              text:
                                  "Hey you! In the mood to talk and maybe find a new friend?",
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 30.0,
                              bottom: 25,
                            ),
                            child: StyledText(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              maxlines: 2,
                              textAlign: TextAlign.center,
                              maxWidth: width * 0.78,
                              text: "Lets get you started!",
                            ),
                          ),
                          Container(
                            alignment: Alignment.center,
                            width: width * 0.83,
                            height: height * 0.4,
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
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                spacing: 20,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  StyledText(
                                    textAlign: TextAlign.center,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    text:
                                        "Enter your mobile number to sign in and start calling.",
                                    color: primaryTextBlackColor,
                                    fontFamily: poppinsFont,
                                  ),
                                  Form(
                                    key: formKey,
                                    child: CustomTextField(
                                      controller: mobileController,
                                      isPassword: false,
                                      maxLines: 1,
                                      keyboardType: TextInputType.phone,
                                      showBorder: true,
                                      borderRadius: 13,
                                      fillColor: textFiledBackgroundColor,
                                      hint: "Enter your mobile number",
                                      validator: Validator.mobileValidator,
                                    ),
                                  ),
                                  CustomInkWell(
                                    borderRadius: 30,
                                    onTap: () {
                                      if (formKey.currentState!.validate()) {
                                        authBloc.add(
                                          RegisterUserEvent(
                                            mobileNo: mobileController.text,
                                            deviceId: _deviceId!,
                                          ),
                                        );
                                      }
                                    },
                                    child: RoundedBorderContainer(
                                      containerHeight: 50,
                                      containerWidth: width * 0.5,
                                      backgroundColor: primaryButtonColor,
                                      borderRadius: 30,
                                      child: StyledText(
                                        color: primaryTextBlackColor,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 20,
                                        text: "Send OTP",
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Visibility(
                    visible: state.status == AuthStatus.registeringUser,
                    child: Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      top: 0,
                      child: Container(
                        height: height,
                        width: width,
                        color: textFiledBackgroundColor.withValues(alpha: 0.7),
                        alignment: Alignment.center,
                        child: customProgressIndicator(visible: true),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
