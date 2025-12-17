import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/AuthBloc/auth_bloc.dart';
import '../../constants/constants.dart';
import '../../util/assets.dart';
import '../../widgets/widgets.dart';

class IncomingCallScreen extends StatefulWidget {
  const IncomingCallScreen({super.key});

  @override
  State<IncomingCallScreen> createState() => _IncomingCallScreenState();
}

class _IncomingCallScreenState extends State<IncomingCallScreen> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    AuthBloc authBloc = context.read<AuthBloc>();

    return SafeArea(
      child: Scaffold(
        backgroundColor: primaryBackgroundColor,
        body: Container(
          padding: EdgeInsets.only(top: 50),
          alignment: Alignment.center,
          width: width,
          height: height,
          child: Padding(
            padding: const EdgeInsets.only(
              right: 8.0,
              left: 8.0,
              top: 24.0,
              bottom: 100.0,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Stack(
                      children: [
                        Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: primaryButtonColor,
                            border: Border.all(
                              color: primaryButtonColor,
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(99.50),
                          ),
                          width: 150,
                          height: 150,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(99),
                            child: Image.asset(
                              fit: BoxFit.contain,
                              Assets.callingPic,
                              width: 152,
                              height: 152,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Image.asset(
                            Assets.star,
                            width: 50,
                            height: 50,
                          ),
                        ),
                      ],
                    ),
                    StyledText(
                      text: "Angelina",
                      fontSize: 32,
                      fontWeight: FontWeight.w500,
                      fontFamily: poppinsBoldFont,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(Assets.locationIcon, width: 18, height: 18),
                        const SizedBox(width: 5),
                        StyledText(
                          text: "Gujarat",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(width: 10),
                        Image.asset(Assets.chatIcon, width: 18, height: 18),
                        const SizedBox(width: 5),
                        StyledText(
                          text: "Hindi",
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomInkWell(
                        onTap: () {},
                        borderRadius: 99,
                        child: Container(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.call_rounded,
                            color: primaryContainerColor,
                          ),
                        ),
                      ),
                      CustomInkWell(
                        onTap: () {},
                        borderRadius: 99,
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
                    ],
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
