import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_event.dart';
import 'package:traders_talk/models/traders_talk_user.dart';

import '../../bloc/AuthBloc/auth_state.dart';
import '../../constants/constants.dart';
import '../../routes/app_routes.dart';
import '../../util/ui_helper.dart';
import '../../widgets/widgets.dart';

class MyAccountScreen extends StatefulWidget {
  const MyAccountScreen({super.key});

  @override
  State<MyAccountScreen> createState() => _MyAccountScreenState();
}

class _MyAccountScreenState extends State<MyAccountScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;

    return SafeArea(
      child: Scaffold(
        backgroundColor: primaryBackgroundColor,
        appBar: AppBar(
          backgroundColor: primaryBackgroundColor,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.navigate_before_sharp,
              color: primaryTextBlackColor,
            ),
          ),
        ),
        body: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            final TradersTalkUser? user = state.user;
            if (user == null) {
              return const Scaffold(
                backgroundColor: primaryBackgroundColor,
                body: Center(child: Text("User data not available.")),
              );
            } else {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  alignment: Alignment.bottomCenter,
                  height: height,
                  width: width,
                  child: Container(
                    width: width,
                    height: height * 0.75,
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
                        top: 24.0,
                      ),
                      child: Column(
                        spacing: 22,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            decoration: ShapeDecoration(
                              color: textFiledBackgroundColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(99),
                              ),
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
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                              ),
                              child: CustomListTile(
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.profileUpdateScreen,
                                  );
                                },
                                width: width,
                                titleText: "Profile Update",
                                tileColor: textFiledBackgroundColor,
                                trailingIcon: Icon(
                                  Icons.arrow_forward_sharp,
                                  color: Colors.black,
                                ),
                                leading: Icon(Icons.edit, color: Colors.black),
                              ),
                            ),
                          ),
                          Container(
                            decoration: ShapeDecoration(
                              color: textFiledBackgroundColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(99),
                              ),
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
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                              ),
                              child: CustomListTile(
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.changeProfilePhotoAvatar,
                                  );
                                },
                                width: width,
                                titleText: "Add Photo or  Avatar",
                                tileColor: textFiledBackgroundColor,
                                trailingIcon: Icon(
                                  Icons.arrow_forward_sharp,
                                  color: Colors.black,
                                ),
                                leading: Icon(
                                  CupertinoIcons.photo_fill_on_rectangle_fill,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                          // Container(
                          //   decoration: ShapeDecoration(
                          //     color: textFiledBackgroundColor,
                          //     shape: RoundedRectangleBorder(
                          //       borderRadius: BorderRadius.circular(99),
                          //     ),
                          //     shadows: [
                          //       BoxShadow(
                          //         color: Color(0x2B000000),
                          //         blurRadius: 3.90,
                          //         offset: Offset(0, 4),
                          //         spreadRadius: 0,
                          //       ),
                          //     ],
                          //   ),
                          //   child: Padding(
                          //     padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          //     child: CustomListTile(
                          //       width: width,
                          //       titleText: "Blocked list",
                          //       tileColor: textFiledBackgroundColor,
                          //       trailingIcon: Icon(
                          //         Icons.arrow_forward_sharp,
                          //         color: Colors.black,
                          //       ),
                          //       leading: Icon(Icons.block, color: Colors.black),
                          //     ),
                          //   ),
                          // ),
                          Container(
                            decoration: ShapeDecoration(
                              color: textFiledBackgroundColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(99),
                              ),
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
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                              ),
                              child: CustomListTile(
                                onTap: () {
                                  UiHelper.showCustomDialog(
                                    title: StyledText(
                                      textAlign: TextAlign.center,
                                      maxlines: 2,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      lineHeight: 1.14,
                                      text:
                                          "We’ll miss you!\n Do you really want to log out?",
                                    ),
                                    approveButtonText: "Yes",
                                    cancelButtonText: "No",
                                    onApprove: () {
                                      context.read<AuthBloc>().add(
                                        LogoutEvent(
                                          mobileNo: user.mobileNo.toString(),
                                          memberId: user.memberId,
                                        ),
                                      );
                                      Navigator.pop(context);
                                    },
                                    onReject: () {
                                      Navigator.pop(context);
                                    },
                                  );
                                },
                                width: width,
                                titleText: "Logout",
                                tileColor: textFiledBackgroundColor,
                                trailingIcon: Icon(
                                  Icons.arrow_forward_sharp,
                                  color: Colors.black,
                                ),
                                leading: Icon(
                                  Icons.login_outlined,
                                  color: Colors.black,
                                ),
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
          },
        ),
      ),
    );
  }
}
