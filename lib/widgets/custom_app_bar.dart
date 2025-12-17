import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/constants/constants.dart';
import 'package:traders_talk/constants/session_manager.dart';

import '../bloc/AuthBloc/auth_bloc.dart';
import '../bloc/AuthBloc/auth_state.dart';
import '../bloc/DbHandlerBloc/db_handler_bloc.dart';
import '../bloc/DbHandlerBloc/db_handler_state.dart';
import '../routes/app_routes.dart';
import '../util/assets.dart';
import 'package:traders_talk/widgets/widgets.dart';

class CustomAppBar extends StatelessWidget {
  final Widget? profilePicture;
  final List<Widget>? action;
  final Widget? leading;
  final bool isBackButton;
  final double leadingWidth;
  final Color? color;
  final double? elevation;
  final bool showColor;
  final bool isRechargeOrHistoryScreen;

  const CustomAppBar({
    super.key,
    this.leadingWidth = 0,
    this.leading,
    this.profilePicture,
    this.action,
    this.elevation,
    this.isBackButton = true,
    this.showColor = true,
    this.isRechargeOrHistoryScreen = false,

    this.color = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    String? location = SessionManager().user?.stateName;
    // return Container(
    //   decoration: showColor
    //       ? BoxDecoration(
    //           boxShadow: [
    //             BoxShadow(
    //               color: Color(0x19000000),
    //               blurRadius: 4,
    //               offset: Offset(0, 2),
    //               spreadRadius: 0,
    //             ),
    //             BoxShadow(
    //               color: Color(0x11000000),
    //               blurRadius: 4,
    //               offset: Offset(0, -3),
    //               spreadRadius: 0,
    //             ),
    //           ],
    //           color: color,
    //           borderRadius: BorderRadius.only(
    //             bottomLeft: Radius.circular(30),
    //             bottomRight: Radius.circular(30),
    //           ),
    //         )
    //       : null,
    // child: AppBar(
    //   elevation: showColor ? 10 : 0,
    //   forceMaterialTransparency: showColor ? true : false,
    //   scrolledUnderElevation: 0,
    //   titleSpacing: leading != null ? 0 : 16,
    //   leading: isBackButton
    //       ? IconButton(
    //           onPressed: () {
    //             Navigator.pop(context);
    //           },
    //           icon: Icon(
    //             size: 28,
    //             Icons.navigate_before_sharp,
    //             color: primaryTextBlackColor,
    //           ),
    //         )
    //       : leading,
    //   leadingWidth: leadingWidth,
    //   automaticallyImplyLeading: false,
    //   actionsPadding: EdgeInsets.only(right: 20),
    //   backgroundColor: color,
    //   actions: action,
    //   bottom: PreferredSize(
    //     preferredSize: Size(width, 70),
    //     child: Padding(
    //       padding: const EdgeInsets.all(8.0),
    //       child: Row(
    //         spacing: 10,
    //         children: [
    //           CustomInkWell(
    //             borderRadius: 99,
    //             onTap: () {
    //               Navigator.pushNamed(context, AppRoutes.profileScreen);
    //             },
    //             child: Container(
    //               alignment: Alignment.center,
    //               decoration: BoxDecoration(
    //                 shape: BoxShape.circle,
    //                 border: Border.all(color: primaryButtonColor, width: 1.5),
    //               ),
    //               width: 53,
    //               height: 53,
    //               child: BlocBuilder<AuthBloc, AuthState>(
    //                 builder: (context, state) => ClipRRect(
    //                   borderRadius: BorderRadius.circular(99),
    //                   child: state.user?.profilePicture == null
    //                       ? Image.asset(
    //                           Assets.profilePicIcon,
    //                           width: 55,
    //                           height: 55,
    //                         )
    //                       : CachedNetworkImage(
    //                           imageUrl: state.user!.profilePicture!,
    //                           placeholder: (context, url) {
    //                             return Container(
    //                               width: width * 0.28,
    //                               alignment: Alignment.center,
    //                               child: customProgressIndicator(
    //                                 visible: true,
    //                               ),
    //                             );
    //                           },
    //                           fit: BoxFit.contain,
    //                           width: 55,
    //                           height: 55,
    //                         ),
    //                 ),
    //               ),
    //             ),
    //           ),
    //           Column(
    //             spacing: 5,
    //             crossAxisAlignment: CrossAxisAlignment.start,
    //             children: [
    //               if (location != null)
    //                 Row(
    //                   spacing: 5,
    //                   children: [
    //                     Image.asset(
    //                       Assets.locationIcon,
    //                       width: 16,
    //                       height: 16,
    //                     ),
    //                     StyledText(
    //                       maxlines: 1,
    //                       maxWidth: width * 0.75,
    //                       text: location,
    //                       fontWeight: FontWeight.w500,
    //                       fontSize: 16,
    //                     ),
    //                   ],
    //                 ),
    //               RoundedBorderContainer(
    //                 alignment: Alignment.center,
    //                 containerWidth: 200,
    //                 containerHeight: 31.78,
    //                 borderRadius: 10,
    //                 backgroundColor: isRechargeOrHistoryScreen
    //                     ? primaryContainerColor
    //                     : textFiledBackgroundColor,
    //                 child: BlocBuilder<DbHandlerBloc, DbHandlerState>(
    //                   builder: (context, state) => Row(
    //                     spacing: 5,
    //                     mainAxisAlignment: MainAxisAlignment.center,
    //                     children: [
    //                       Image.asset(Assets.wallet, scale: 2),
    //                       StyledText(
    //                         text: "${state.walletBalance}",
    //                         fontSize: 15,
    //                         fontWeight: FontWeight.w500,
    //                       ),
    //                       Image.asset(Assets.minutesIcon, scale: 2),
    //                       StyledText(
    //                         text: "${state.walletMinutes} min",
    //                         fontSize: 15,
    //                         fontWeight: FontWeight.w500,
    //                       ),
    //                     ],
    //                   ),
    //                 ),
    //               ),
    //             ],
    //           ),
    //           const Spacer(),
    //           Image.asset(Assets.appIcon, scale: 32),
    //           const SizedBox(width: 5),
    //         ],
    //       ),
    //     ),
    //   ),
    // ),
    // child:
    return Container(
      decoration: showColor
          ? BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Color(0x19000000),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                  spreadRadius: 0,
                ),
                BoxShadow(
                  color: Color(0x11000000),
                  blurRadius: 4,
                  offset: Offset(0, -3),
                  spreadRadius: 0,
                ),
              ],
              color: color,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            )
          : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (isBackButton)
              CustomInkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.navigate_before_sharp,
                  color: primaryTextBlackColor,
                  size: 30,
                ),
              ),
            CustomInkWell(
              borderRadius: 99,
              onTap: () =>
                  Navigator.pushNamed(context, AppRoutes.profileScreen),
              child: Container(
                width: 53,
                height: 53,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: primaryButtonColor, width: 1.5),
                ),
                child: BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) => ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: state.user?.profilePicture == null
                        ? Image.asset(
                            Assets.profilePicIcon,
                            width: 55,
                            height: 55,
                          )
                        : CachedNetworkImage(
                            imageUrl: state.user!.profilePicture!,
                            placeholder: (context, url) => Center(
                              child: customProgressIndicator(visible: true),
                            ),
                            fit: BoxFit.cover,
                            width: 55,
                            height: 55,
                          ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (location != null)
                  Row(
                    children: [
                      Image.asset(Assets.locationIcon, width: 16, height: 16),
                      const SizedBox(width: 5),
                      SizedBox(
                        width: width * 0.4,
                        // Constrain width to prevent overflow
                        child: StyledText(
                          text: location,
                          maxlines: 1,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                if (location != null) const SizedBox(height: 5),
                Container(
                  height: 32,
                  decoration: BoxDecoration(
                    color: isRechargeOrHistoryScreen
                        ? primaryContainerColor
                        : textFiledBackgroundColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: BlocBuilder<DbHandlerBloc, DbHandlerState>(
                      builder: (context, state) => Row(
                        spacing: 5,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Image.asset(Assets.wallet, scale: 2),
                          StyledText(
                            text: "${state.walletBalance}",
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                          Image.asset(Assets.minutesIcon, scale: 2),
                          StyledText(
                            text: "${state.walletMinutes}",
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Image.asset(Assets.appIcon, scale: 30),
            const SizedBox(width: 5),
          ],
        ),
      ),
    );
    // );
  }
}
