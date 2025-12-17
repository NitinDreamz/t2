import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_event.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/constants/session_manager.dart';
import 'package:traders_talk/util/ui_helper.dart';
import '../../bloc/AuthBloc/auth_bloc.dart';
import '../../bloc/DbHandlerBloc/db_handler_event.dart';
import '../../constants/constants.dart';
import '../../models/language_list_response_model.dart';
import '../../models/traders_talk_user.dart';
import '../../util/validator.dart';
import '../../widgets/widgets.dart';

class ProfileUpdateScreen extends StatefulWidget {
  const ProfileUpdateScreen({super.key});

  @override
  State<ProfileUpdateScreen> createState() => _ProfileUpdateScreenState();
}

class _ProfileUpdateScreenState extends State<ProfileUpdateScreen> {
  final SessionManager sessionManager = SessionManager();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController userAddressController = TextEditingController();
  final TextEditingController userLocationController = TextEditingController();
  List<LanguageModel> languageList = [];
  String? selectedLanguage;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      UiHelper.getLanguageList();
      TradersTalkUser user = sessionManager.user!;
      userNameController.text = user.displayName!;
      userAddressController.text = user.address!;
      userLocationController.text = user.city!;
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    AuthBloc authBloc = context.read<AuthBloc>();
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
    TradersTalkUser user = sessionManager.user!;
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
        body: BlocConsumer<DbHandlerBloc, DbHandlerState>(
          listener: (context, state) {
            if (state.status == DbStatus.errorInFetchingLanguageList ||
                state.status == DbStatus.errorInUpdatingProfile) {
              UiHelper.showSnackBar(state.responseMessage!);
            } else if (state.status == DbStatus.languageListFetched) {
              languageList =
                  state.languageListResponseModel?.data?.languagelists ?? [];
              if (user.languages!.isNotEmpty) {
                setState(() {
                  selectedLanguage = user.languages;
                });
              }
            } else if (state.status == DbStatus.profileUpdated) {
              UiHelper.showSnackBar(state.responseMessage!);
              authBloc.add(
                GetMemberDetailsEvent(
                  memberId: authBloc.sessionManager.memberId!,
                ),
              );
              Navigator.pop(context);
            }
          },
          builder: (context, state) {
            if (state.languageListResponseModel != null) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  alignment: Alignment.bottomCenter,
                  height: height,
                  width: width,
                  child: SingleChildScrollView(
                    child: Container(
                      width: width,
                      height: height * 0.80,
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
                          top: 50.0,
                          bottom: 8.0,
                        ),
                        child: Column(
                          spacing: 12,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                RoundedBorderContainer(
                                  containerWidth: 100,
                                  containerHeight: 100,
                                  borderRadius: 99,
                                  borderColor: primaryButtonColor,
                                  borderWidth: 2,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(99),
                                    child: user.profilePicture != null
                                        ? CachedNetworkImage(
                                            imageUrl: user.profilePicture!,
                                            fit: BoxFit.contain,
                                            width: 100,
                                            height: 100,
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
                                            color: primaryButtonColor,
                                            size: 50,
                                          ),
                                  ),
                                ),
                              ],
                            ),
                            StyledText(
                              maxWidth: width * 0.7,
                              textAlign: TextAlign.center,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              text: "Update Username",
                            ),
                            CustomTextField(
                              bottomPadding: 0,
                              controller: userNameController,
                              isPassword: false,
                              maxLines: 1,
                              keyboardType: TextInputType.text,
                              showBorder: true,
                              borderRadius: 30,
                              fillColor: textFiledBackgroundColor,
                              hint: "Enter your username",
                            ),
                            StyledText(
                              maxWidth: width * 0.7,
                              textAlign: TextAlign.center,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              text: "Update Location",
                            ),
                            CustomTextField(
                              bottomPadding: 0,
                              controller: userLocationController,
                              isPassword: false,
                              maxLines: 1,
                              keyboardType: TextInputType.text,
                              showBorder: true,
                              borderRadius: 30,
                              fillColor: textFiledBackgroundColor,
                              hint: "Enter your Location",
                            ),
                            StyledText(
                              maxWidth: width * 0.7,
                              textAlign: TextAlign.center,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              text: "Update Address",
                            ),
                            CustomTextField(
                              bottomPadding: 0,
                              controller: userAddressController,
                              isPassword: false,
                              maxLines: 1,
                              keyboardType: TextInputType.text,
                              showBorder: true,
                              borderRadius: 30,
                              fillColor: textFiledBackgroundColor,
                              hint: "Enter your address",
                            ),
                            StyledText(
                              maxWidth: width * 0.7,
                              textAlign: TextAlign.center,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              text: "Update Language",
                            ),
                            CustomDropdown(
                              borderColor: primaryButtonColor,
                              borderRadius: 30,
                              items: languageList
                                  .map(
                                    (language) => DropdownMenuItem<String>(
                                      value: language.name,
                                      child: StyledText(
                                        maxWidth: width,
                                        text: language.name!,
                                        fontSize: 14,
                                        color: primaryTextBlackColor,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              validator: Validator.mandatoryValidator,
                              onChanged: (value) {
                                setState(() {
                                  selectedLanguage = value;
                                });
                              },
                              hint: StyledText(
                                maxWidth: width,
                                text: "Select Language",
                                fontSize: 14,
                                color: hintTextColor,
                                fontWeight: FontWeight.w400,
                              ),
                              value: selectedLanguage,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 30.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomInkWell(
                                    borderRadius: 30,
                                    onTap: () {
                                      dbHandlerBloc.add(
                                        UpdateMemberProfileEvent(
                                          memberId: user.memberId,
                                          userName: userNameController.text,
                                          address: userAddressController.text,
                                          language: selectedLanguage!,
                                          location: userLocationController.text,
                                        ),
                                      );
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
                ),
              );
            } else {
              return Container(
                height: height,
                width: width,
                color: textFiledBackgroundColor,
                alignment: Alignment.center,
                child: customProgressIndicator(visible: true),
              );
            }
          },
        ),
      ),
    );
  }
}
