import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_event.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/models/Call/call_history_response_model.dart';
import 'package:traders_talk/util/ui_helper.dart';
import '../constants/constants.dart';
import '../network/connection_manager.dart';
import '../util/validator.dart';
import '../widgets/widgets.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final TextEditingController reasonController = TextEditingController();

  List<CallHistory> callHistoryList = [];
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  final formKey = GlobalKey<FormState>();

  Future<void> checkConnection() async {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) async {
      if (await ConnectionManager.isConnected()) {
        UiHelper.getCallHistoryList();
      }
    });
  }

  @override
  void initState() {
    UiHelper.getCallHistoryList();
    checkConnection();
    super.initState();
  }

  @override
  dispose() {
    _connectivitySubscription?.cancel();
    reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();

    return SafeArea(
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(width, 80),
          child: CustomAppBar(
            isBackButton: false,
            showColor: false,
            isRechargeOrHistoryScreen: true,
            color: primaryBackgroundColor,
          ),
        ),
        backgroundColor: primaryBackgroundColor,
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
            child: BlocConsumer<DbHandlerBloc, DbHandlerState>(
              listener: (context, state) {
                if (state.status == DbStatus.errorInFetchingCallHistoryList ||
                    state.status == DbStatus.errorInAddingReport) {
                  UiHelper.showSnackBar(state.responseMessage ?? 'Error');
                } else if (state.status == DbStatus.callHistoryListFetched) {
                  callHistoryList = state.callHistoryResponseModel?.data ?? [];
                } else if (state.status == DbStatus.reportAddedSuccessfully) {
                  UiHelper.getUserReportList();
                  UiHelper.showSnackBar(
                    state.responseMessage ?? 'User Reported Successfully',
                  );
                }
              },
              builder: (context, state) =>
                  state.callHistoryResponseModel != null
                  ? callHistoryList.isNotEmpty
                        ? Padding(
                            padding: const EdgeInsets.only(
                              right: 8.0,
                              left: 8.0,
                            ),
                            child: ListView.separated(
                              separatorBuilder: (context, index) => Divider(
                                color: primaryTextBlackColor.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                              itemCount: callHistoryList.length,
                              itemBuilder: (context, index) {
                                return Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CustomListTile(
                                      trailingIcon: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          if (callHistoryList[index]
                                                  .durationInSeconds! >
                                              0)
                                            StyledText(
                                              color: primaryTextBlackColor,
                                              fontWeight: FontWeight.w400,
                                              text:
                                                  callHistoryList[index]
                                                      .startTime
                                                      ?.substring(0, 5) ??
                                                  '0:0',
                                              fontSize: 12,
                                            ),
                                          StyledText(
                                            color: primaryTextBlackColor,
                                            fontWeight: FontWeight.w500,
                                            letterSpacing: 0,
                                            text: DateFormat("d MMM yyyy")
                                                .format(
                                                  DateTime.parse(
                                                    callHistoryList[index]
                                                        .createdDate!,
                                                  ),
                                                ),
                                            fontSize: 12,
                                          ),
                                        ],
                                      ),
                                      width: width,
                                      leading: Container(
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: primaryButtonColor,
                                            width: 1.5,
                                          ),
                                        ),
                                        width: 53,
                                        height: 53,
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            99,
                                          ),
                                          child: CachedNetworkImage(
                                            imageUrl: callHistoryList[index]
                                                .profilePictureBase64!,
                                            width: 55,
                                            height: 55,
                                            placeholder: (context, url) {
                                              return Container(
                                                width: width * 0.28,
                                                alignment: Alignment.center,
                                                child: customProgressIndicator(
                                                  visible: true,
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                      subTitle: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        spacing: 5,
                                        children: [
                                          displayCallIcon(
                                            callHistoryList[index].callType!,
                                            callHistoryList[index].status!,
                                          ),
                                          Visibility(
                                            replacement: callStatus(
                                              callHistoryList[index].status!,
                                              callHistoryList[index].callType!,
                                            ),
                                            visible:
                                                callHistoryList[index]
                                                    .durationInSeconds!
                                                    .toInt() >
                                                0,
                                            child: StyledText(
                                              maxWidth: width * 0.4,
                                              text:
                                                  "${UiHelper.formatCallDuration(callHistoryList[index].durationInSeconds!.toDouble())} ${callHistoryList[index].callType!} call",
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                      titleText:
                                          callHistoryList[index].callType ==
                                              "Incoming"
                                          ? callHistoryList[index].callerName!
                                          : callHistoryList[index]
                                                .receiverName!,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        right: 5.0,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          CustomInkWell(
                                            onTap: () {
                                              UiHelper.showCustomDialog(
                                                title: Column(
                                                  spacing: 10,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        StyledText(
                                                          fontSize: 15,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          text:
                                                              "Why do you want to report ?",
                                                        ),
                                                      ],
                                                    ),
                                                    Form(
                                                      key: formKey,
                                                      child: CustomTextField(
                                                        controller:
                                                            reasonController,
                                                        isPassword: false,
                                                        maxLines: 3,
                                                        keyboardType:
                                                            TextInputType.text,
                                                        maxCharacterLimit: 100,
                                                        borderRadius: 30,
                                                        showBorder: true,
                                                        validator: Validator
                                                            .mandatoryValidator,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                approveButtonText: 'Ok',
                                                cancelButtonText: 'Cancel',
                                                onApprove: () {
                                                  if (formKey.currentState!
                                                      .validate()) {
                                                    if (Navigator.canPop(
                                                      context,
                                                    )) {
                                                      Navigator.pop(context);
                                                    }
                                                    dbHandlerBloc.add(
                                                      AddReportEvent(
                                                        reporterId:
                                                            callHistoryList[index]
                                                                .callerId!,
                                                        reason: reasonController
                                                            .text,
                                                        targetId:
                                                            callHistoryList[index]
                                                                .receiverId!,
                                                      ),
                                                    );
                                                  }
                                                },
                                                onReject: () {
                                                  if (Navigator.canPop(
                                                    context,
                                                  )) {
                                                    Navigator.pop(context);
                                                  }
                                                },
                                              );
                                            },
                                            child: StyledText(
                                              lineHeight: 0,
                                              text: "Report",
                                              color: Colors.red,
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          )
                        : const Center(
                            child: SizedBox(
                              height: 20,
                              child: StyledText(text: "No Call History"),
                            ),
                          )
                  : state.status == DbStatus.fetchingCallHistoryList
                  ? customProgressIndicator(visible: true)
                  : const Center(
                      child: SizedBox(
                        height: 20,
                        child: StyledText(text: "Something went wrong !"),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Icon displayCallIcon(String callType, String status) {
    switch (callType) {
      case "Incoming":
        if (status == 'Call Reject') {
          return Icon(
            Icons.block,
            color: Colors.red,
            size: 12,
            fontWeight: FontWeight.bold,
          );
        } else if (status == 'Call Cancel') {
          return Icon(
            Icons.call_missed_rounded,
            color: Colors.red,
            size: 12,
            fontWeight: FontWeight.bold,
          );
        } else {
          return Icon(
            Icons.call_received_outlined,
            color: Colors.green,
            size: 16,
            fontWeight: FontWeight.bold,
          );
        }
      case "Outgoing":
        if (status == 'Call Cancel') {
          return Icon(
            Icons.remove_circle_outline_outlined,
            color: Colors.red,
            size: 12,
            fontWeight: FontWeight.bold,
          );
        } else if (status == 'Call Reject') {
          return Icon(
            Icons.block,
            color: Colors.red,
            size: 12,
            fontWeight: FontWeight.bold,
          );
        } else {
          return Icon(
            Icons.call_made_outlined,
            color: Colors.green,
            size: 16,
            fontWeight: FontWeight.bold,
          );
        }
      default:
        return Icon(
          Icons.phone_callback,
          color: Colors.green,
          size: 16,
          fontWeight: FontWeight.bold,
        );
    }
  }

  Widget callStatus(String status, String callType) {
    switch (status) {
      case "Call Cancel":
        if (callType == 'Incoming') {
          return StyledText(
            text: "missed call",
            fontWeight: FontWeight.w500,
            fontSize: 12,
            color: Colors.red,
          );
        } else {
          return StyledText(
            text: "cancelled",
            fontWeight: FontWeight.w500,
            fontSize: 12,
          );
        }
      case "No Answer":
        if (callType == 'Incoming') {
          return StyledText(
            text: "missed call",
            fontWeight: FontWeight.w500,
            fontSize: 12,
            color: Colors.red,
          );
        } else {
          return StyledText(
            text: "No Answer",
            fontWeight: FontWeight.w500,
            fontSize: 12,
          );
        }
      case "Call Reject":
        return StyledText(
          text: 'rejected',
          fontWeight: FontWeight.w500,
          fontSize: 12,
        );
      default:
        return StyledText(text: "");
    }
  }
}
