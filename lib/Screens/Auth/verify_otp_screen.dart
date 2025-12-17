import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_event.dart';
import 'package:traders_talk/constants/constants.dart';
import 'package:traders_talk/util/ui_helper.dart';
import '../../bloc/AuthBloc/auth_bloc.dart';
import '../../bloc/AuthBloc/auth_state.dart';
import '../../constants/session_manager.dart';
import '../../routes/app_routes.dart';
import '../../util/assets.dart';
import '../../widgets/widgets.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String mobileNo;

  const VerifyOtpScreen({super.key, required this.mobileNo});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final TextEditingController _pinputController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  String? _deviceId;

  @override
  void initState() {
    getDeviceId();
    super.initState();
  }

  @override
  void dispose() {
    _pinputController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> getDeviceId() async {
    _deviceId = await SessionManager().getDeviceUuid();
  }

  validateOtp(String enteredOTP, String realOTP) {
    if (enteredOTP == realOTP) {
      return null;
    } else {
      return 'Invalid OTP';
    }
  }

  final defaultPinTheme = PinTheme(
    width: 40,
    height: 40,
    textStyle: const TextStyle(
      fontSize: 14,
      color: primaryTextBlackColor,
      fontWeight: FontWeight.w600,
    ),
    decoration: BoxDecoration(
      color: textFiledBackgroundColor,
      border: Border.all(color: primaryBorderColor),
      borderRadius: BorderRadius.circular(12),
    ),
  );

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    AuthBloc authBloc = context.read<AuthBloc>();

    return SafeArea(
      child: Scaffold(
        backgroundColor: primaryBackgroundColor,
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state.status == AuthStatus.errorInVerifyingOtp) {
              UiHelper.showSnackBar(state.responseMessage!);
            } else if (state.status == AuthStatus.otpVerified) {
              UiHelper.showSnackBar("OTP Verified Successfully");
              if (state.isAlreadyRegistered == true) {
                Navigator.pushReplacementNamed(context, AppRoutes.mainScreen);
              } else {
                Navigator.pushReplacementNamed(context, AppRoutes.genderScreen);
              }
            }
          },
          builder: (context, state) => SizedBox(
            height: height,
            width: width,
            child: Stack(
              children: [
                Center(
                  child: SingleChildScrollView(
                    child: Column(
                      spacing: 16,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(Assets.appIcon, width: 70, height: 70),
                        StyledText(
                          text: "Verify your number",
                          fontSize: 28,
                          textAlign: TextAlign.center,
                          fontFamily: poppinsBoldFont,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                          color: primaryTextBlackColor,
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
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                StyledText(
                                  textAlign: TextAlign.center,
                                  fontSize: 15,
                                  maxWidth: width * 0.7,
                                  fontWeight: FontWeight.w400,
                                  maxlines: 2,
                                  text:
                                      "We’ve sent a 6-digit OTP to your mobile. Enter it below to continue.",
                                  color: primaryTextBlackColor,
                                  fontFamily: poppinsFont,
                                ),
                                Pinput(
                                  controller: _pinputController,
                                  focusNode: _focusNode,
                                  length: 6,
                                  defaultPinTheme: defaultPinTheme,
                                  disabledPinTheme: defaultPinTheme,
                                  focusedPinTheme: defaultPinTheme,
                                  submittedPinTheme: defaultPinTheme.copyWith(
                                    decoration: defaultPinTheme.decoration!
                                        .copyWith(
                                          color: const Color.fromRGBO(
                                            234,
                                            239,
                                            243,
                                            1,
                                          ),
                                          border: Border.all(
                                            color: Colors.green.shade300,
                                          ),
                                        ),
                                  ),
                                  errorPinTheme: defaultPinTheme.copyWith(
                                    decoration: defaultPinTheme.decoration!
                                        .copyWith(
                                          border: Border.all(
                                            color: Colors.red.shade300,
                                            width: 2,
                                          ),
                                        ),
                                  ),
                                ),
                                Column(
                                  spacing: 8,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    IgnorePointer(
                                      ignoring:
                                          state.status ==
                                          AuthStatus.verifyingOtp,
                                      child: InkWell(
                                        onTap: () {
                                          if (_pinputController
                                              .text
                                              .isNotEmpty) {
                                            authBloc.add(
                                              VerifyOTPEvent(
                                                mobileNo: widget.mobileNo,
                                                otp: _pinputController.text,
                                              ),
                                            );
                                          } else {
                                            UiHelper.showSnackBar(
                                              "Please enter OTP",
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
                                            fontSize: 18,
                                            text: "Verify & Continue",
                                          ),
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        authBloc.add(
                                          RegisterUserEvent(
                                            mobileNo: widget.mobileNo,
                                            deviceId: _deviceId!,
                                          ),
                                        );
                                      },
                                      child: StyledText(
                                        textAlign: TextAlign.center,
                                        fontSize: 12,
                                        maxWidth: width * 0.7,
                                        fontWeight: FontWeight.w600,
                                        maxlines: 2,
                                        text: "Resend OTP",
                                        color: textButtonColor,
                                        fontFamily: poppinsFont,
                                      ),
                                    ),
                                  ],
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
                  visible: state.status == AuthStatus.verifyingOtp,
                  child: Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    top: 0,
                    child: Container(
                      height: height,
                      width: width,
                      color: Colors.white12,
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
    );
  }
}
