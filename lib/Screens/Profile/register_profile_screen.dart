import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_event.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/models/state_list_response_model.dart';
import 'package:traders_talk/network/file_handler.dart';
import 'package:traders_talk/util/ui_helper.dart';

import '../../bloc/AuthBloc/auth_bloc.dart';
import '../../bloc/AuthBloc/auth_state.dart';
import '../../constants/constants.dart';
import '../../routes/app_routes.dart';
import '../../util/permission_manager.dart';
import '../../util/validator.dart';
import '../../widgets/widgets.dart';

class RegisterProfileScreen extends StatefulWidget {
  const RegisterProfileScreen({super.key});

  @override
  State<RegisterProfileScreen> createState() => _RegisterProfileScreenState();
}

class _RegisterProfileScreenState extends State<RegisterProfileScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  List<StateModel> stateList = [];
  FileWithStatus fileWithStatus = FileWithStatus(
    file: null,
    message: "",
    status: false,
  );
  DateTime? birthDate;
  String? selectedState;

  @override
  void dispose() {
    nameController.dispose();
    userNameController.dispose();
    cityController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    UiHelper.getStateList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    AuthBloc authBloc = context.read<AuthBloc>();
    String mobileNo = authBloc.state.mobileNo ?? '';

    return SafeArea(
      child: Scaffold(
        backgroundColor: primaryBackgroundColor,
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, authState) {
            if (authState.status == AuthStatus.errorInCompletingProfile) {
              UiHelper.showSnackBar(authState.responseMessage ?? "Error");
            } else if (authState.status == AuthStatus.profileCompleted) {
              Navigator.pushReplacementNamed(context, AppRoutes.mainScreen);
            }
          },
          builder: (context, authState) => BlocConsumer<DbHandlerBloc, DbHandlerState>(
            listener: (context, dbState) {
              if (dbState.status == DbStatus.errorInFetchingStateList ||
                  dbState.status == DbStatus.errorInFetchingLanguageList) {
                UiHelper.showSnackBar(dbState.responseMessage!);
              } else if (dbState.status == DbStatus.stateListFetched) {
                stateList =
                    dbState.stateListResponseModel?.data?.statelists ?? [];
              }
            },
            builder: (context, dbState) {
              if (dbState.status == DbStatus.fetchingStateList ||
                  dbState.status == DbStatus.fetchingLanguageList) {
                return Center(
                  child: Container(
                    height: height,
                    width: width,
                    color: textFiledBackgroundColor,
                    child: customProgressIndicator(visible: true),
                  ),
                );
              } else {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    margin: EdgeInsets.only(top: height * 0.06),
                    height: height,
                    width: width,
                    child: Stack(
                      children: [
                        Positioned(
                          top: 60,
                          left: 0,
                          right: 0,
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
                              child: SingleChildScrollView(
                                child: Form(
                                  key: formKey,
                                  child: Column(
                                    spacing: 5,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      StyledText(
                                        maxWidth: width * 0.7,
                                        textAlign: TextAlign.center,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        text: "Name",
                                      ),
                                      CustomTextField(
                                        bottomPadding: 10,
                                        controller: nameController,
                                        isPassword: false,
                                        maxLines: 1,
                                        keyboardType: TextInputType.name,
                                        showBorder: true,
                                        borderRadius: 30,
                                        fillColor: textFiledBackgroundColor,
                                        hint: "Enter your name",
                                        validator: Validator.nameValidator,
                                      ),
                                      StyledText(
                                        maxWidth: width * 0.7,
                                        textAlign: TextAlign.center,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        text: "Username",
                                      ),
                                      CustomTextField(
                                        bottomPadding: 10,
                                        controller: userNameController,
                                        isPassword: false,
                                        maxLines: 1,
                                        keyboardType: TextInputType.text,
                                        showBorder: true,
                                        borderRadius: 30,
                                        fillColor: textFiledBackgroundColor,
                                        hint: "Enter your username",
                                        validator: Validator.mandatoryValidator,
                                      ),
                                      StyledText(
                                        maxWidth: width * 0.7,
                                        textAlign: TextAlign.center,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        text: "Birthdate",
                                      ),
                                      CustomInkWell(
                                        onTap: () async {
                                          DateTime? pickedDate =
                                              await UiHelper.customDatePicker(
                                                context,
                                                "Select your Birthdate",
                                                initialDate: DateTime.now(),
                                              );
                                          if (pickedDate != null) {
                                            setState(() {
                                              birthDate = pickedDate;
                                            });
                                          }
                                        },
                                        borderRadius: 30,
                                        child: RoundedBorderContainer(
                                          containerWidth: width,
                                          containerHeight: 46,
                                          backgroundColor:
                                              textFiledBackgroundColor,
                                          borderRadius: 30,
                                          borderWidth: 1,
                                          alignment: Alignment.centerLeft,
                                          borderColor: primaryButtonColor,
                                          child: Padding(
                                            padding: const EdgeInsets.all(12.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                StyledText(
                                                  textAlign: TextAlign.start,
                                                  fontSize: 14,
                                                  text: birthDate != null
                                                      ? DateFormat(
                                                          'dd-MM-yyyy',
                                                        ).format(birthDate!)
                                                      : "Select you Birthdate",
                                                  color: birthDate != null
                                                      ? primaryTextBlackColor
                                                      : hintTextColor,
                                                ),
                                                Icon(
                                                  Icons.calendar_month,
                                                  color: primaryButtonColor,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      StyledText(
                                        maxWidth: width * 0.7,
                                        textAlign: TextAlign.center,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        text: "State",
                                      ),
                                      CustomDropdown(
                                        borderColor: primaryButtonColor,
                                        borderRadius: 30,
                                        items: stateList
                                            .map(
                                              (
                                                state,
                                              ) => DropdownMenuItem<String>(
                                                value: state.name,
                                                child: StyledText(
                                                  maxWidth: width * 0.6,
                                                  text: state.name!,
                                                  fontSize: 14,
                                                  color: primaryTextBlackColor,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            )
                                            .toList(),
                                        onChanged: (value) {
                                          setState(() {
                                            selectedState = value;
                                          });
                                        },
                                        hint: StyledText(
                                          maxWidth: width,
                                          text: "Select State",
                                          fontSize: 14,
                                          color: hintTextColor,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        validator: Validator.mandatoryValidator,
                                        value: selectedState,
                                      ),
                                      StyledText(
                                        maxWidth: width * 0.7,
                                        textAlign: TextAlign.center,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        text: "City",
                                      ),
                                      CustomTextField(
                                        bottomPadding: 10,
                                        controller: cityController,
                                        isPassword: false,
                                        maxLines: 1,
                                        keyboardType: TextInputType.text,
                                        showBorder: true,
                                        borderRadius: 30,
                                        fillColor: textFiledBackgroundColor,
                                        hint: "Enter your city",
                                        validator: Validator.mandatoryValidator,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 30.0,
                                        ),
                                        child: Row(
                                          spacing: 5,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            CustomInkWell(
                                              borderRadius: 30,
                                              onTap: () {
                                                if (formKey.currentState!
                                                        .validate() &&
                                                    fileWithStatus.file !=
                                                        null) {
                                                  authBloc.add(
                                                    CompleteProfileEvent(
                                                      mobileNo: mobileNo,
                                                      name: nameController.text,
                                                      userName:
                                                          userNameController
                                                              .text,
                                                      birthDate: DateFormat(
                                                        'dd-MM-yyyy',
                                                      ).format(birthDate!),
                                                      image: fileWithStatus,
                                                      state: selectedState!,
                                                      city: cityController.text,
                                                    ),
                                                  );
                                                } else {
                                                  UiHelper.showSnackBar(
                                                    "Please select profile picture",
                                                  );
                                                }
                                              },
                                              child: RoundedBorderContainer(
                                                containerHeight: 50,
                                                containerWidth: width * 0.4,
                                                backgroundColor:
                                                    primaryButtonColor,
                                                borderRadius: 30,
                                                child: StyledText(
                                                  color: primaryTextBlackColor,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 20,
                                                  text: "Save",
                                                ),
                                              ),
                                            ),
                                            customProgressIndicator(
                                              visible:
                                                  authState.status ==
                                                  AuthStatus.completingProfile,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomInkWell(
                                onTap: () async {
                                  if (await PermissionManager.checkFilePickingPermissionStatus()) {
                                    FileWithStatus pickedFile =
                                        await FileHandler.pickFile(
                                          isImage: true,
                                          maxFileSizeInMB: 5,
                                          maxFileSizeInBytes: 5 * 1024 * 1024,
                                        );
                                    if (pickedFile.status) {
                                      setState(() {
                                        fileWithStatus = pickedFile;
                                      });
                                    }
                                  } else {
                                    await PermissionManager.requestMixedFilePermission();
                                  }
                                },
                                borderRadius: 99,
                                child: CircleAvatar(
                                  backgroundColor: primaryButtonColor,
                                  radius: 62,
                                  child: Stack(
                                    children: [
                                      CircleAvatar(
                                        backgroundColor:
                                            textFiledBackgroundColor,
                                        radius: 60,
                                        child: fileWithStatus.file != null
                                            ? ClipRRect(
                                                clipBehavior: Clip.hardEdge,
                                                borderRadius:
                                                    BorderRadius.circular(99),
                                                child: Image.file(
                                                  fit: BoxFit.cover,
                                                  width: 120,
                                                  height: 120,
                                                  File(
                                                    fileWithStatus
                                                        .file!
                                                        .filePath,
                                                  ),
                                                ),
                                              )
                                            : Icon(
                                                Icons.person,
                                                size: 50,
                                                color: primaryButtonColor,
                                              ),
                                      ),
                                      Positioned(
                                        bottom: -10,
                                        right: 5,
                                        child: IconButton(
                                          onPressed: () async {
                                            if (await PermissionManager.checkFilePickingPermissionStatus()) {
                                              FileWithStatus pickedFile =
                                                  await FileHandler.pickFile(
                                                    isImage: true,
                                                    maxFileSizeInMB: 5,
                                                    maxFileSizeInBytes:
                                                        5 * 1024 * 1024,
                                                  );
                                              if (pickedFile.status) {
                                                setState(() {
                                                  fileWithStatus = pickedFile;
                                                });
                                              }
                                            } else {
                                              await PermissionManager.requestMixedFilePermission();
                                            }
                                          },
                                          icon: Icon(
                                            Icons.add_circle_outlined,
                                            color: primaryButtonColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
