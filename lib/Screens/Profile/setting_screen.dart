import 'package:flutter/material.dart';
import 'package:traders_talk/util/ui_helper.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../constants/constants.dart';
import '../../routes/app_routes.dart';
import '../../widgets/widgets.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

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
        body: Padding(
          padding: const EdgeInsets.only(
            right: 16.0,
            left: 16,
            top: 8,
            bottom: 16.0,
          ),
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
                  spacing: 24,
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
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: CustomListTile(
                          onTap: () async {
                            final url = appUrl;
                            if (await canLaunchUrl(Uri.parse(url))) {
                              await launchUrl(
                                Uri.parse(url),
                                mode: LaunchMode.externalApplication,
                              );
                            } else {
                              UiHelper.showSnackBar("Cannot Launch url");
                            }
                          },
                          width: width,
                          titleText: "Help",
                          tileColor: textFiledBackgroundColor,
                          trailingIcon: Icon(
                            Icons.arrow_forward_sharp,
                            color: Colors.black,
                          ),
                          leading: Icon(Icons.help, color: Colors.black),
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
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: CustomListTile(
                          onTap: () async {
                            final url = appUrl;
                            if (await canLaunchUrl(Uri.parse(url))) {
                              await launchUrl(
                                Uri.parse(url),
                                mode: LaunchMode.externalApplication,
                              );
                            } else {
                              UiHelper.showSnackBar("Cannot Launch url");
                            }
                          },
                          width: width,
                          titleText: "FAQ",
                          tileColor: textFiledBackgroundColor,
                          trailingIcon: Icon(
                            Icons.arrow_forward_sharp,
                            color: Colors.black,
                          ),
                          leading: Icon(Icons.help_center, color: Colors.black),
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
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: CustomListTile(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.reportListScreen,
                            );
                          },
                          width: width,
                          titleText: "Report list",
                          tileColor: textFiledBackgroundColor,
                          trailingIcon: Icon(
                            Icons.arrow_forward_sharp,
                            color: Colors.black,
                          ),
                          leading: Icon(Icons.block, color: Colors.black),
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
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: CustomListTile(
                          onTap: () async {
                            final url = appUrl;
                            if (await canLaunchUrl(Uri.parse(url))) {
                              await launchUrl(
                                Uri.parse(url),
                                mode: LaunchMode.externalApplication,
                              );
                            } else {
                              UiHelper.showSnackBar("Cannot Launch url");
                            }
                          },
                          width: width,
                          titleText: "Customer Support",
                          tileColor: textFiledBackgroundColor,
                          trailingIcon: Icon(
                            Icons.arrow_forward_sharp,
                            color: Colors.black,
                          ),
                          leading: Icon(
                            Icons.support_agent,
                            color: Colors.black,
                          ),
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
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: CustomListTile(
                          onTap: () async {
                            final url = appUrl;
                            if (await canLaunchUrl(Uri.parse(url))) {
                              await launchUrl(
                                Uri.parse(url),
                                mode: LaunchMode.externalApplication,
                              );
                            } else {
                              UiHelper.showSnackBar("Cannot Launch url");
                            }
                          },
                          width: width,
                          titleText: "Privacy Policy",
                          tileColor: textFiledBackgroundColor,
                          trailingIcon: Icon(
                            Icons.arrow_forward_sharp,
                            color: Colors.black,
                          ),
                          leading: Icon(
                            Icons.privacy_tip_sharp,
                            color: Colors.black,
                          ),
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
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: CustomListTile(
                          width: width,
                          titleText: "Share app",
                          tileColor: textFiledBackgroundColor,
                          trailingIcon: Icon(
                            Icons.arrow_forward_sharp,
                            color: Colors.black,
                          ),
                          leading: Icon(Icons.share, color: Colors.black),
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
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: CustomListTile(
                          width: width,
                          titleText: "Permanently Delete Account",
                          tileColor: textFiledBackgroundColor,
                          trailingIcon: Icon(
                            Icons.arrow_forward_sharp,
                            color: Colors.black,
                          ),
                          leading: Icon(Icons.delete, color: Colors.black),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
