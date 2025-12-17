import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/models/active_member_list_response_model.dart';
import 'package:traders_talk/util/ui_helper.dart';
import '../constants/constants.dart';
import '../routes/app_routes.dart';
import '../util/assets.dart';
import '../widgets/widgets.dart';

class StartCallingScreen extends StatefulWidget {
  const StartCallingScreen({super.key});

  @override
  State<StartCallingScreen> createState() => _StartCallingScreenState();
}

class _StartCallingScreenState extends State<StartCallingScreen> {
  List<ActiveMember> memberList = [];

  @override
  void initState() {
    UiHelper.getActiveMemberList();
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
          preferredSize: Size(width, 120),
          child: CustomAppBar(
            isBackButton: true,
            showColor: false,
            color: primaryBackgroundColor,
          ),
        ),
        body: Padding(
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
                borderRadius: BorderRadius.circular(20),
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
                right: 16.0,
                left: 16.0,
                top: 16.0,
                bottom: 8.0,
              ),
              child: BlocConsumer<DbHandlerBloc, DbHandlerState>(
                builder: (context, state) {
                  if (state.activeMemberListResponseModel != null) {
                    return GridView.builder(
                      itemCount: memberList.length,
                      itemBuilder: (context, index) {
                        return CallerInfoContainer(
                          memberId: memberList[index].memberId!.toInt(),
                          stateName: memberList[index].stateName ?? 'N/A',
                          name: memberList[index].displayName ?? 'N/A',
                          mood: memberList[index].mood ?? "",
                          language: memberList[index].languages ?? 'N/A',
                          imgUrl: memberList[index].profilePictureBase64,
                        );
                      },
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisSpacing: 24,
                        mainAxisSpacing: 24,
                        childAspectRatio: 0.86,
                        crossAxisCount: 2,
                      ),
                    );
                  } else if (state.status ==
                      DbStatus.fetchingActiveMemberList) {
                    return Center(
                      child: customProgressIndicator(visible: true),
                    );
                  } else {
                    return SizedBox(
                      height: 20,
                      child: StyledText(text: "Something went wrong !"),
                    );
                  }
                },
                listener: (context, state) {
                  if (state.status ==
                      DbStatus.errorInFetchingActiveMemberList) {
                    UiHelper.showSnackBar(state.responseMessage ?? 'Error');
                  } else if (state.status ==
                      DbStatus.activeMembersListFetched) {
                    memberList =
                        state
                            .activeMemberListResponseModel
                            ?.data
                            ?.memberslists ??
                        [];
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget CallerInfoContainer({
    required String name,
    required String mood,
    required String language,
    required String stateName,
    required int memberId,
    String? imgUrl,
  }) {
    return Stack(
      children: [
        RoundedBorderContainer(
          isShadow: true,
          borderRadius: 20,
          alignment: Alignment.center,
          backgroundColor: textFiledBackgroundColor,
          child: Column(
            spacing: 5,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: primaryButtonColor,
                  border: Border.all(color: primaryButtonColor, width: 1.5),
                  borderRadius: BorderRadius.circular(99.50),
                ),
                width: 55,
                height: 55,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: imgUrl != null
                      ? CachedNetworkImage(
                          imageUrl: imgUrl,
                          fit: BoxFit.cover,
                          width: 53,
                          height: 53,
                          placeholder: (context, url) {
                            return Container(
                              width: 28,
                              alignment: Alignment.center,
                              child: customProgressIndicator(visible: true),
                            );
                          },
                        )
                      : Icon(
                          Icons.person,
                          color: primaryTextBlackColor,
                          size: 30,
                        ),
                ),
              ),
              StyledText(
                textAlign: TextAlign.center,
                text: name,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              if (mood.isNotEmpty)
                CachedNetworkImage(
                  errorWidget: (context, url, error) => Icon(Icons.error),
                  imageUrl: mood,
                  fit: BoxFit.cover,
                  width: 33,
                  height: 33,
                  placeholder: (context, url) {
                    return Container(
                      width: 28,
                      alignment: Alignment.center,
                      child: customProgressIndicator(visible: true),
                    );
                  },
                ),
              InkWell(
                onTap: () {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.callScreen,
                    arguments: [
                      memberId,
                      name,
                      language,
                      stateName,
                      imgUrl ?? '',
                    ],
                  );
                },
                child: RoundedBorderContainer(
                  isShadow: true,
                  containerHeight: 30,
                  containerWidth: 110,
                  backgroundColor: primaryButtonColor,
                  borderRadius: 16,
                  alignment: Alignment.center,
                  child: Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      StyledText(
                        textAlign: TextAlign.center,
                        color: primaryTextBlackColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        text: "Start Call",
                      ),
                      Icon(Icons.call, color: primaryTextBlackColor, size: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 0,
          top: 0,
          child: Image.asset(Assets.star, width: 50, height: 50),
        ),
      ],
    );
  }
}
