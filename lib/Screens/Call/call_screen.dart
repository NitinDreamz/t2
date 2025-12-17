import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_bloc.dart';
import 'package:traders_talk/util/permission_manager.dart';
import '../../bloc/AuthBloc/auth_state.dart';
import '../../routes/app_routes.dart';
import '../../util/providers/navigation_provider.dart';
import '../../widgets/widgets.dart';
import '../../constants/constants.dart';
import '../../util/assets.dart';

class CallScreen extends StatefulWidget {
  final int memberId;
  final String displayName;
  final String language;
  final String stateName;
  final String image;

  const CallScreen({
    super.key,
    required this.memberId,
    required this.displayName,
    required this.language,
    required this.stateName,
    required this.image,
  });

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    return SafeArea(
      child: Scaffold(
        backgroundColor: primaryBackgroundColor,
        appBar: PreferredSize(
          preferredSize: Size(width, 80),
          child: CustomAppBar(
            isRechargeOrHistoryScreen: true,
            isBackButton: true,
            showColor: false,
            color: primaryBackgroundColor,
          ),
        ),
        body: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) => Padding(
            padding: const EdgeInsets.only(
              right: 8.0,
              left: 8,
              top: 8,
              bottom: 8.0,
            ),
            child: Container(
              alignment: Alignment.center,
              width: width,
              height: height,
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
                  right: 8.0,
                  left: 8.0,
                  top: 8.0,
                  bottom: 8.0,
                ),
                child: Column(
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
                            child: widget.image.isNotEmpty
                                ? CachedNetworkImage(
                                    errorWidget: (context, url, error) {
                                      return Icon(Icons.error);
                                    },
                                    fit: BoxFit.cover,
                                    imageUrl: widget.image,
                                    width: 152,
                                    height: 152,
                                    placeholder: (context, url) {
                                      return Container(
                                        width: width * 0.28,
                                        alignment: Alignment.center,
                                        child: customProgressIndicator(
                                          visible: true,
                                        ),
                                      );
                                    },
                                  )
                                : Icon(
                                    Icons.person,
                                    size: 50,
                                    color: primaryTextBlackColor,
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
                      text: widget.displayName,
                      fontSize: 32,
                      fontWeight: FontWeight.w500,
                      fontFamily: poppinsBoldFont,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(Assets.locationIcon, width: 18, height: 18),
                        const SizedBox(width: 5),
                        Visibility(
                          visible: widget.stateName.isNotEmpty,
                          child: StyledText(
                            textAlign: TextAlign.center,
                            maxWidth: width * 0.7,
                            maxlines: 2,
                            text: widget.stateName,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 10),
                        Visibility(
                          visible: widget.language.isNotEmpty,
                          child: Image.asset(
                            Assets.chatIcon,
                            width: 18,
                            height: 18,
                          ),
                        ),
                        const SizedBox(width: 5),
                        StyledText(
                          text: widget.language,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 40.0),
                      child: InkWell(
                        onTap: () async {
                          if (state.user!.balanceMinutes != null &&
                              state.user!.balanceMinutes! > 0) {
                            if (await PermissionManager.checkCallPermission()) {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.dialerScreen,
                                arguments: [
                                  widget.memberId,
                                  widget.displayName,
                                  widget.image,
                                  false,
                                  "",
                                  0,
                                  0,
                                ],
                              );
                            } else {
                              await PermissionManager.requestCallPermissions();
                            }
                          } else {
                            showCustomDialog(
                              title: StyledText(
                                lineHeight: 0,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                textAlign: TextAlign.center,
                                text: "Not Enough balance !\n Please Recharge",
                              ),
                              approveButtonText: "Recharge",
                              cancelButtonText: "Cancel",
                              onApprove: () {
                                context.read<NavigationProvider>().changeIndex(
                                  1,
                                );
                                Navigator.pop(context);
                                if (Navigator.canPop(context)) {
                                  Navigator.pop(context);
                                }
                              },
                              onReject: () {
                                Navigator.pop(context);
                              },
                            );
                          }
                        },
                        child: RoundedBorderContainer(
                          containerHeight: 40,
                          containerWidth: width * 0.4,
                          backgroundColor: primaryButtonColor,
                          borderRadius: 30,
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              spacing: 10,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                StyledText(
                                  textAlign: TextAlign.center,
                                  color: primaryTextBlackColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                  text: "Call",
                                ),
                                Icon(
                                  Icons.call,
                                  color: primaryTextBlackColor,
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Visibility(
                      visible:
                          state.user!.balanceMinutes != null &&
                          state.user!.balanceMinutes! > 0,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 20.0),
                        child: StyledText(
                          textAlign: TextAlign.center,
                          maxlines: 2,
                          maxWidth: width * 0.7,
                          letterSpacing: -0.5,
                          lineHeight: 1.3,
                          text:
                              "You can Call ${widget.displayName} for ${state.user!.balanceMinutes}  minutes",
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          fontFamily: poppinsBoldFont,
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

  showCustomDialog({
    required Widget title,
    required String approveButtonText,
    required String cancelButtonText,
    required void Function() onApprove,
    required void Function() onReject,
    double buttonRadius = 24,
  }) {
    return showDialog(
      context: context,
      useSafeArea: true,
      builder: (dialogContext) {
        return Dialog(
          alignment: Alignment.center,
          backgroundColor: primaryContainerColor,
          shadowColor: textFiledBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          insetPadding: EdgeInsets.all(6),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              spacing: 20,
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                title,
                Wrap(
                  runSpacing: 10,
                  spacing: 10,
                  runAlignment: WrapAlignment.center,
                  children: [
                    CustomInkWell(
                      onTap: onApprove,
                      borderRadius: buttonRadius,
                      child: RoundedBorderContainer(
                        isShadow: true,
                        containerHeight: 40,
                        containerWidth: 100,
                        backgroundColor: primaryButtonColor,
                        borderRadius: 30,
                        alignment: Alignment.center,
                        child: StyledText(
                          textAlign: TextAlign.center,
                          color: primaryTextBlackColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                          text: approveButtonText,
                        ),
                      ),
                    ),
                    CustomInkWell(
                      onTap: onReject,
                      borderRadius: buttonRadius,
                      child: RoundedBorderContainer(
                        isShadow: true,
                        containerHeight: 40,
                        containerWidth: 100,
                        backgroundColor: primaryBackgroundColor,
                        borderRadius: buttonRadius,
                        alignment: Alignment.center,
                        child: StyledText(
                          textAlign: TextAlign.center,
                          color: primaryTextBlackColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                          text: cancelButtonText,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
