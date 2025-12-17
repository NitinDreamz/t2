import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart' as p;
import 'package:traders_talk/bloc/AuthBloc/auth_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_event.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_event.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/models/avatar_response_list.dart';
import 'package:traders_talk/models/traders_talk_user.dart';
import 'package:traders_talk/util/ui_helper.dart';

import '../../bloc/AuthBloc/auth_state.dart';
import '../../constants/constants.dart';
import '../../constants/session_manager.dart';
import '../../network/file_handler.dart';
import '../../util/permission_manager.dart';
import '../../widgets/widgets.dart';

class ChangeProfilePhotoAvatar extends StatefulWidget {
  const ChangeProfilePhotoAvatar({super.key});

  @override
  State<ChangeProfilePhotoAvatar> createState() =>
      _ChangeProfilePhotoAvatarState();
}

class _ChangeProfilePhotoAvatarState extends State<ChangeProfilePhotoAvatar> {
  final SessionManager sessionManager = SessionManager();
  FileWithStatus fileWithStatus = FileWithStatus(
    file: null,
    message: "",
    status: false,
  );

  @override
  void initState() {
    UiHelper.getAvatarList();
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
            if (state.status == DbStatus.errorInUpdatingProfilePicture) {
              UiHelper.showSnackBar(state.responseMessage ?? 'Error');
            } else if (state.status == DbStatus.profilePictureUpdated) {
              UiHelper.showSnackBar(state.responseMessage!);
              authBloc.add(
                GetMemberDetailsEvent(memberId: user.memberId.toString()),
              );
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
                            text: "Change Profile Photo",
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Stack(
                                children: [
                                  BlocBuilder<AuthBloc, AuthState>(
                                    builder: (context, state) => CustomInkWell(
                                      onTap: () async {},
                                      borderRadius: 99,
                                      child: CircleAvatar(
                                        backgroundColor: primaryButtonColor,
                                        radius: 52,
                                        child: CircleAvatar(
                                          backgroundColor:
                                              textFiledBackgroundColor,
                                          radius: 50,
                                          child:
                                              state.user?.profilePicture != null
                                              ? ClipRRect(
                                                  clipBehavior: Clip.hardEdge,
                                                  borderRadius:
                                                      BorderRadius.circular(99),
                                                  child: Image.network(
                                                    fit: BoxFit.contain,
                                                    width: 120,
                                                    height: 120,
                                                    state.user!.profilePicture!,
                                                  ),
                                                )
                                              : Icon(
                                                  Icons.person,
                                                  size: 50,
                                                  color: primaryButtonColor,
                                                ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: -10,
                                    right: -5,
                                    child: IconButton(
                                      onPressed: () async {
                                        await picAndUploadProfilePicture(
                                          dbHandlerBloc: dbHandlerBloc,
                                          user: user,
                                        );
                                      },
                                      icon: Icon(
                                        Icons.add_circle,
                                        color: primaryButtonColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          StyledText(
                            maxWidth: width * 0.7,
                            textAlign: TextAlign.center,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            text: "Select Avatar",
                          ),
                          BlocBuilder<DbHandlerBloc, DbHandlerState>(
                            builder: (context, state) {
                              if (state.avatarResponseList != null) {
                                List<AvatarModel> avtarList =
                                    state
                                        .avatarResponseList!
                                        .data
                                        ?.avatarlist ??
                                    [];
                                return Expanded(
                                  child: GridView.builder(
                                    itemCount: avtarList.length,
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 3,
                                          crossAxisSpacing: 10,
                                          mainAxisSpacing: 10,
                                        ),
                                    itemBuilder: (context, index) {
                                      return CustomInkWell(
                                        onTap: () {
                                          dbHandlerBloc.add(
                                            UpdateProfilePictureEvent(
                                              memberId: user.memberId,
                                              image: avtarList[index]
                                                  .profilePicture!,
                                              imageType:
                                                  avtarList[index].imageext!,
                                            ),
                                          );
                                        },
                                        borderRadius: 12,
                                        child: RoundedBorderContainer(
                                          containerHeight: 94,
                                          containerWidth: 94,
                                          backgroundColor:
                                              primaryBackgroundColor,
                                          borderRadius: 12,
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            child: Image.memory(
                                              base64Decode(
                                                avtarList[index]
                                                    .profilePicture!,
                                              ),
                                              width: 100,
                                              height: 100,
                                              fit: BoxFit.cover,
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

  Future<void> picAndUploadProfilePicture({
    required DbHandlerBloc dbHandlerBloc,
    required TradersTalkUser user,
  }) async {
    String? fileType;
    String? base64String;
    if (await PermissionManager.checkFilePickingPermissionStatus()) {
      FileWithStatus pickedFile = await FileHandler.pickFile(
        isImage: true,
        maxFileSizeInMB: 5,
        maxFileSizeInBytes: 5 * 1024 * 1024,
      );
      if (pickedFile.status) {
        setState(() {
          fileWithStatus = pickedFile;
        });
        final File finalFile = File(pickedFile.file!.filePath);
        List<int> fileBytes = await finalFile.readAsBytes();
        fileType = p.extension(finalFile.path).substring(1);
        base64String = base64Encode(fileBytes);
        dbHandlerBloc.add(
          UpdateProfilePictureEvent(
            memberId: user.memberId,
            image: base64String,
            imageType: fileType,
          ),
        );
      }
    } else {
      await PermissionManager.requestMixedFilePermission();
    }
  }
}
