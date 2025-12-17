import 'dart:async';
import 'dart:math';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_event.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/constants/constants.dart';
import 'package:traders_talk/constants/session_manager.dart';
import 'package:traders_talk/models/Top_Member_List_Response_Model.dart';
import 'package:traders_talk/models/random_top_member_list_response_model.dart';
import 'package:traders_talk/util/ui_helper.dart';
import '../bloc/AuthBloc/auth_bloc.dart';
import '../network/connection_manager.dart';
import '../routes/app_routes.dart';
import '../widgets/widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late String location;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  List<RandomMember> randomList = [];

  @override
  void initState() {
    UiHelper.getMemberDetails();
    _loadRandomMembers();
    checkConnection();
    super.initState();
  }

  void _loadRandomMembers() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
      dbHandlerBloc.add(
        GetRandomTopMemberListEvent(
          memberId: SessionManager().memberId.toString(),
        ),
      );
    });
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  Future<void> checkConnection() async {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) async {
      if (await ConnectionManager.isConnected()) {
        UiHelper.getMemberDetails();
        _loadRandomMembers();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    return SafeArea(
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(width, 90),
          child: CustomAppBar(
            showColor: true,
            color: primaryContainerColor,
            isBackButton: false,
          ),
        ),
        backgroundColor: primaryBackgroundColor,
        body: RefreshIndicator(
          onRefresh: _handleRefresh,
          child: SizedBox(
            height: height,
            width: width,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 25, left: 20),
                    child: Row(
                      children: [
                        StyledText(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          maxlines: 2,
                          textAlign: TextAlign.center,
                          maxWidth: width * 0.78,
                          text: "People waiting to call",
                        ),
                      ],
                    ),
                  ),
                  BlocBuilder<DbHandlerBloc, DbHandlerState>(
                    builder: (context, state) => Container(
                      height: 175,
                      width: width,
                      alignment: Alignment.center,
                      child: state.status == DbStatus.fetchingTopMemberList
                          ? customProgressIndicator(visible: true)
                          : state.topMemberListResponseModel?.data != null
                          ? GridView.builder(
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemCount: state
                                  .topMemberListResponseModel!
                                  .data!
                                  .memberslists!
                                  .length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    childAspectRatio: 1,
                                    crossAxisSpacing: 10,
                                    mainAxisSpacing: 10,
                                    crossAxisCount: 2,
                                  ),
                              itemBuilder: (context, index) {
                                TopMemberList memberList =
                                    state.topMemberListResponseModel!.data!;
                                return homeScreenCallerCard(
                                  memberId: memberList
                                      .memberslists![index]
                                      .memberId!
                                      .toInt(),
                                  name: memberList
                                      .memberslists![index]
                                      .displayName!,
                                  image: memberList
                                      .memberslists![index]
                                      .profilePictureBase64!,
                                  language:
                                      memberList
                                          .memberslists![index]
                                          .languages ??
                                      '',
                                  stateName:
                                      memberList
                                          .memberslists![index]
                                          .stateName ??
                                      '',
                                  isUserScreen: false,
                                );
                              },
                            )
                          : SizedBox.shrink(),
                    ),
                  ),
                  SizedBox(height: 70),
                  // Random Calling Section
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
                        state.status == DbStatus.fetchingTopRandomList
                        ? Container(
                            height: 170,
                            alignment: Alignment.center,
                            child: customProgressIndicator(visible: true),
                          )
                        : Container(
                            height: 170,
                            width: width,
                            alignment: Alignment.center,
                            child: Container(
                              alignment: Alignment.center,
                              width: width * 0.83,
                              height: height * 0.18,
                              decoration: ShapeDecoration(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                color:
                                    primaryContainerColor, // White background
                                shadows: [
                                  BoxShadow(
                                    color: Color(0x2B000000),
                                    blurRadius: 3.90,
                                    offset: Offset(0, 4),
                                    spreadRadius: 0,
                                  ),
                                ],
                              ),
                              child: Column(
                                spacing: 10,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Random Calling Title
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    child: Row(
                                      children: [
                                        StyledText(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          maxlines: 2,
                                          textAlign: TextAlign.center,
                                          maxWidth: width * 0.78,
                                          text: "",
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Random Calling Button
                                  CustomInkWell(
                                    borderRadius: 30,
                                    onTap: () {
                                      if (randomList.isNotEmpty) {
                                        final random = Random();
                                        // Filter out the current user from the random list
                                        final filteredList = randomList
                                            .where(
                                              (member) =>
                                                  member.memberId !=
                                                  int.tryParse(
                                                    SessionManager().memberId ??
                                                        "0",
                                                  ),
                                            )
                                            .toList();

                                        if (filteredList.isNotEmpty) {
                                          final int randomInt = random.nextInt(
                                            filteredList.length,
                                          );
                                          Navigator.pushNamed(
                                            context,
                                            AppRoutes.dialerScreen,
                                            arguments: [
                                              filteredList[randomInt].memberId!,
                                              filteredList[randomInt]
                                                  .displayName,
                                              filteredList[randomInt]
                                                  .profilePictureBase64,
                                              false,
                                              "",
                                              0,
                                              0,
                                              true, // isRandomCall flag
                                            ],
                                          );
                                        } else {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'No other members available for random calling',
                                              ),
                                            ),
                                          );
                                        }
                                      } else {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'No members available for random calling',
                                            ),
                                          ),
                                        );
                                      }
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
                                          fontSize: 18,
                                          text: "Random Calling",
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        StyledText(
                                          letterSpacing: -0.15,
                                          lineHeight: 1.28,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400,
                                          maxlines: 2,
                                          textAlign: TextAlign.center,
                                          maxWidth: width * 0.60,
                                          text: "",
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                  ),
                  SizedBox(height: 20),
                  // Start Calling Section
                  // Container(
                  //   alignment: Alignment.center,
                  //   width: width * 0.83,
                  //   height: height * 0.23,
                  //   decoration: ShapeDecoration(
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(30),
                  //     ),
                  //     color: primaryContainerColor,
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
                  //     padding: const EdgeInsets.all(16.0),
                  //     child: Column(
                  //       spacing: 20,
                  //       mainAxisAlignment: MainAxisAlignment.center,
                  //       children: [
                  //         InkWell(
                  //           onTap: () {
                  //             Navigator.pushNamed(
                  //               context,
                  //               AppRoutes.startCallingScreen,
                  //             );
                  //           },
                  //           child: RoundedBorderContainer(
                  //             containerHeight: 50,
                  //             containerWidth: width * 0.5,
                  //             backgroundColor: primaryButtonColor,
                  //             borderRadius: 30,
                  //             alignment: Alignment.center,
                  //             child: Padding(
                  //               padding: const EdgeInsets.all(8.0),
                  //               child: Row(
                  //                 spacing: 8,
                  //                 mainAxisAlignment: MainAxisAlignment.center,
                  //                 children: [
                  //                   Image.asset(Assets.startCall, scale: 1.7),
                  //                   StyledText(
                  //                     color: primaryTextBlackColor,
                  //                     fontWeight: FontWeight.w400,
                  //                     fontSize: 18,
                  //                     text: "Start Calling",
                  //                   ),
                  //                 ],
                  //               ),
                  //             ),
                  //           ),
                  //         ),
                  //     ],
                  //    ),
                  //  ),
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleRefresh() {
    final Completer<void> completer = Completer<void>();
    UiHelper.getMemberDetails();
    context
        .read<AuthBloc>()
        .stream
        .firstWhere((state) {
          return state.status == AuthStatus.memberDetailsFetched;
        })
        .then((_) {
          completer.complete();
        });

    return completer.future;
  }
}
