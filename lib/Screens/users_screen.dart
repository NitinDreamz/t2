import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_event.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/constants/constants.dart';
import 'package:traders_talk/models/random_top_member_list_response_model.dart';
import '../constants/session_manager.dart';
import '../routes/app_routes.dart';
import '../widgets/widgets.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  List<RandomMember> randomList = [];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();

      dbHandlerBloc.add(
        GetRandomTopMemberListEvent(
          memberId: SessionManager().memberId.toString(),
        ),
      );
    });
    super.initState();
  }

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
            isBackButton: false,
            showColor: true,
            color: primaryContainerColor,
          ),
        ),
        body: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20, left: 20),
              child: Row(
                children: [
                  StyledText(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    maxlines: 1,
                    textAlign: TextAlign.center,
                    maxWidth: width * 0.78,
                    text: "Best Buddies",
                  ),
                ],
              ),
            ),
            BlocConsumer<DbHandlerBloc, DbHandlerState>(
              listener: (context, state) {
                if (state.status == DbStatus.topRandomListFetched) {
                  randomList =
                      state
                          .randomTopMemberListResponseModel
                          ?.data
                          ?.memberslists ??
                      [];
                }
              },
              builder: (context, state) =>
                  state.status == DbStatus.fetchingTopMemberList
                  ? customProgressIndicator(visible: true)
                  : state.topMemberListResponseModel != null
                  ? Container(
                      height: 90,
                      width: width,
                      alignment: Alignment.center,
                      child: ListView.separated(
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 20),
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        scrollDirection: Axis.horizontal,
                        itemCount: state
                            .topMemberListResponseModel!
                            .data!
                            .memberslists!
                            .length,
                        itemBuilder: (context, index) {
                          return homeScreenCallerCard(
                            isUserScreen: true,
                            memberId: state
                                .topMemberListResponseModel!
                                .data!
                                .memberslists![index]
                                .memberId!
                                .toInt(),
                            name: state
                                .topMemberListResponseModel!
                                .data!
                                .memberslists![index]
                                .displayName!,
                            image: state
                                .topMemberListResponseModel!
                                .data!
                                .memberslists![index]
                                .profilePictureBase64!,
                            language:
                                state
                                    .topMemberListResponseModel!
                                    .data!
                                    .memberslists![index]
                                    .languages ??
                                '',
                            stateName:
                                state
                                    .topMemberListResponseModel!
                                    .data!
                                    .memberslists![index]
                                    .stateName ??
                                '',
                          );
                        },
                      ),
                    )
                  : SizedBox.shrink(),
            ),
            CustomInkWell(
              borderRadius: 30,
              onTap: () {
                final random = Random();
                final int randomInt = random.nextInt(randomList.length);
                Navigator.pushNamed(
                  context,
                  AppRoutes.dialerScreen,
                  arguments: [
                    randomList[randomInt].memberId!,
                    randomList[randomInt].displayName,
                    randomList[randomInt].profilePictureBase64,
                    false,
                    "",
                    0,
                    0,
                  ],
                );
                // Navigator.pushNamed(
                //   context,
                //   AppRoutes.callScreen,
                //   arguments: [
                //     randomList[randomInt].memberId!,
                //     randomList[randomInt].displayName,
                //     randomList[randomInt].languages,
                //     randomList[randomInt].stateName,
                //     randomList[randomInt].profilePictureBase64,
                //   ],
                // );
              },
              child: RoundedBorderContainer(
                isShadow: true,
                containerHeight: 40,
                containerWidth: width * 0.4,
                backgroundColor: primaryButtonColor,
                borderRadius: 30,
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: StyledText(
                    textAlign: TextAlign.center,
                    color: primaryTextBlackColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    text: "Random Calling",
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10.0, bottom: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  StyledText(
                    letterSpacing: -0.15,
                    lineHeight: 1.28,
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    maxlines: 2,
                    textAlign: TextAlign.center,
                    maxWidth: width * 0.60,
                    text:
                        "You never know who’s on the other side let’s find out!",
                  ),
                ],
              ),
            ),
            // BlocBuilder<DbHandlerBloc, DbHandlerState>(
            //   builder: (context, state) {
            //     if (state.randomTopMemberListResponseModel != null &&
            //         state.randomTopMemberListResponseModel!.data != null) {
            //       return Padding(
            //         padding: const EdgeInsets.only(
            //           right: 8.0,
            //           left: 8,
            //           top: 8,
            //           bottom: 8.0,
            //         ),
            //         child: Container(
            //           alignment: Alignment.center,
            //           width: width,
            //           height: height * 0.28,
            //           clipBehavior: Clip.hardEdge,
            //           decoration: ShapeDecoration(
            //             shape: RoundedRectangleBorder(
            //               borderRadius: BorderRadius.circular(40),
            //             ),
            //             color: primaryContainerColor,
            //           ),
            //           child: ListView.builder(
            //             itemCount: randomList.length,
            //             itemBuilder: (context, index) {
            //               return Padding(
            //                 padding: const EdgeInsets.all(8.0),
            //                 child: Container(
            //                   decoration: ShapeDecoration(
            //                     shape: RoundedRectangleBorder(
            //                       borderRadius: BorderRadius.circular(36),
            //                     ),
            //                     color: primaryBackgroundColor,
            //                   ),
            //                   child: CustomListTile(
            //                     onTap: () {
            //                       Navigator.pushNamed(
            //                         context,
            //                         AppRoutes.callScreen,
            //                         arguments: [
            //                           randomList[index].memberId!,
            //                           randomList[index].displayName,
            //                           randomList[index].languages,
            //                           randomList[index].stateName,
            //                           randomList[index].profilePictureBase64,
            //                         ],
            //                       );
            //                     },
            //                     contentPadding: 8,
            //                     tileColor: primaryBackgroundColor,
            //                     trailingIcon: Image.asset(
            //                       Assets.startCall,
            //                       color: primaryButtonColor,
            //                       width: 28,
            //                       height: 28,
            //                     ),
            //                     width: width,
            //                     leading: Container(
            //                       alignment: Alignment.center,
            //                       clipBehavior: Clip.hardEdge,
            //                       decoration: BoxDecoration(
            //                         color: primaryButtonColor,
            //                         border: Border.all(
            //                           color: primaryButtonColor,
            //                           width: 1.5,
            //                         ),
            //                         borderRadius: BorderRadius.only(
            //                           topLeft: Radius.circular(29.50),
            //                           topRight: Radius.circular(29.50),
            //                           bottomLeft: Radius.circular(29.50),
            //                           bottomRight: Radius.circular(29.50),
            //                         ),
            //                       ),
            //                       width: 53,
            //                       height: 53,
            //                       child: ClipRRect(
            //                         borderRadius: BorderRadius.circular(29),
            //                         child: CachedNetworkImage(
            //                           errorWidget: (context, url, error) {
            //                             return Icon(Icons.error);
            //                           },
            //                           fit: BoxFit.cover,
            //                           imageUrl: randomList[index]
            //                               .profilePictureBase64!,
            //                           width: 55,
            //                           height: 55,
            //                           placeholder: (context, url) {
            //                             return Container(
            //                               width: width * 0.28,
            //                               alignment: Alignment.center,
            //                               child: customProgressIndicator(
            //                                 visible: true,
            //                               ),
            //                             );
            //                           },
            //                         ),
            //                       ),
            //                     ),
            //                     subTitle: Row(
            //                       children: [
            //                         CachedNetworkImage(
            //                           errorWidget: (context, url, error) =>
            //                               Icon(Icons.error),
            //                           imageUrl: randomList[index].mood ?? '',
            //                           fit: BoxFit.contain,
            //                           width: 28,
            //                           height: 28,
            //                           placeholder: (context, url) {
            //                             return Container(
            //                               width: 28,
            //                               height: 28,
            //                               alignment: Alignment.center,
            //                               child: customProgressIndicator(
            //                                 visible: true,
            //                               ),
            //                             );
            //                           },
            //                         ),
            //                       ],
            //                     ),
            //                     titleText: randomList[index].displayName ?? '',
            //                   ),
            //                 ),
            //               );
            //             },
            //           ),
            //         ),
            //       );
            //     } else if (state.status == DbStatus.fetchingTopRandomList) {
            //       return customProgressIndicator(visible: true);
            //     } else {
            //       return SizedBox.shrink();
            //     }
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}
