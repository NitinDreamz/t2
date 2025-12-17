import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_event.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_event.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/models/traders_talk_user.dart';
import 'package:traders_talk/util/ui_helper.dart';

import '../../constants/constants.dart';
import '../../widgets/widgets.dart';
import '../constants/session_manager.dart';
import '../models/emoji_response_list.dart';

class ChangeMoodScreen extends StatefulWidget {
  const ChangeMoodScreen({super.key});

  @override
  State<ChangeMoodScreen> createState() => _ChangeMoodScreenState();
}

class _ChangeMoodScreenState extends State<ChangeMoodScreen> {
  final SessionManager sessionManager = SessionManager();
  int? _selectedIndex;
  List<EmojiModel> emojiList = [];

  @override
  void initState() {
    UiHelper.getEmojiList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
    AuthBloc authBloc = context.read<AuthBloc>();
    TradersTalkUser user = sessionManager.user!;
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
        body: BlocConsumer<DbHandlerBloc, DbHandlerState>(
          listener: (context, state) {
            if (state.status == DbStatus.errorInUpdatingMood) {
              UiHelper.showSnackBar(state.responseMessage ?? 'Error');
            } else if (state.status == DbStatus.moodUpdated) {
              UiHelper.showSnackBar(state.responseMessage!);
              authBloc.add(
                GetMemberDetailsEvent(memberId: user.memberId.toString()),
              );
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            }
          },
          builder: (context, state) {
            if (state.status == DbStatus.updatingProfilePicture) {
              return Container(
                height: height,
                width: width,
                color: textFiledBackgroundColor.withValues(alpha: 0.7),
                child: Center(child: customProgressIndicator(visible: true)),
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
                    height: height * 0.85,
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
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        spacing: 18,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          StyledText(
                            maxWidth: width * 0.7,
                            textAlign: TextAlign.center,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            text: "Change Mood",
                          ),
                          BlocBuilder<DbHandlerBloc, DbHandlerState>(
                            builder: (context, state) {
                              if (state.emojiResponseList != null) {
                                emojiList =
                                    state.emojiResponseList!.data?.emojilist ??
                                    [];
                                return Expanded(
                                  child: GridView.builder(
                                    itemCount: emojiList.length,
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 5,
                                          crossAxisSpacing: 10,
                                          mainAxisSpacing: 10,
                                        ),
                                    itemBuilder: (context, index) {
                                      return CustomInkWell(
                                        onTap: () {
                                          setState(() {
                                            _selectedIndex = index;
                                          });
                                        },
                                        borderRadius: 12,
                                        child: RoundedBorderContainer(
                                          containerHeight: 94,
                                          containerWidth: 94,
                                          backgroundColor:
                                              _selectedIndex == index
                                              ? primaryButtonColor
                                              : primaryBackgroundColor,
                                          borderRadius: 12,
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            child: Image.memory(
                                              base64Decode(
                                                emojiList[index]
                                                    .profilePicture!,
                                              ),
                                              fit: BoxFit.contain,
                                              width: 100,
                                              height: 100,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              } else {
                                return Expanded(
                                  child: Container(
                                    alignment: Alignment.center,
                                    color: textFiledBackgroundColor.withValues(
                                      alpha: 0.8,
                                    ),
                                    child: customProgressIndicator(
                                      visible: true,
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 30.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomInkWell(
                                  borderRadius: 30,
                                  onTap: () {
                                    if (_selectedIndex != null) {
                                      updateMood(
                                        dbHandlerBloc: dbHandlerBloc,
                                        user: user,
                                        selectedIndex: _selectedIndex!,
                                      );
                                    } else {
                                      Navigator.pop(context);
                                    }
                                  },
                                  child: RoundedBorderContainer(
                                    containerHeight: 49,
                                    containerWidth: width * 0.4,
                                    backgroundColor: primaryButtonColor,
                                    borderRadius: 30,
                                    child: StyledText(
                                      color: primaryTextBlackColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 20,
                                      text: "Save",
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
          },
        ),
      ),
    );
  }

  Future<void> updateMood({
    required DbHandlerBloc dbHandlerBloc,
    required TradersTalkUser user,
    required int selectedIndex,
  }) async {
    if (emojiList.isNotEmpty) {
      dbHandlerBloc.add(
        UpdateMoodEvent(
          memberId: user.memberId,
          image: emojiList[selectedIndex].profilePicture ?? "",
          imageType: emojiList[selectedIndex].imageext ?? "",
        ),
      );
    }
  }
}
