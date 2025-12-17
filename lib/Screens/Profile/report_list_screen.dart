import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/models/report_list_response_model.dart';

import '../../bloc/DbHandlerBloc/db_handler_event.dart';
import '../../constants/constants.dart';
import '../../network/connection_manager.dart';
import '../../util/ui_helper.dart';
import '../../widgets/widgets.dart';

class ReportListScreen extends StatefulWidget {
  const ReportListScreen({super.key});

  @override
  State<ReportListScreen> createState() => _ReportListScreenState();
}

class _ReportListScreenState extends State<ReportListScreen> {
  List<ReportModel> reportList = [];
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  Future<void> checkConnection() async {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) async {
      if (await ConnectionManager.isConnected()) {
        UiHelper.getUserReportList();
      }
    });
  }

  @override
  void initState() {
    UiHelper.getUserReportList();
    checkConnection();
    super.initState();
  }

  @override
  dispose() {
    _connectivitySubscription?.cancel();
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
          preferredSize: Size(width, 120),
          child: CustomAppBar(
            isBackButton: true,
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
                if (state.status == DbStatus.errorInFetchingReportList ||
                    state.status == DbStatus.errorInDeletingReport) {
                  UiHelper.showSnackBar(state.responseMessage ?? 'Error');
                } else if (state.status == DbStatus.reportListFetched) {
                  reportList = state.reportListResponseModel?.data ?? [];
                } else if (state.status == DbStatus.reportDeleted) {
                  UiHelper.showSnackBar(
                    state.responseMessage ?? 'Report Deleted',
                  );
                  UiHelper.getUserReportList();
                }
              },
              builder: (context, state) => state.reportListResponseModel != null
                  ? reportList.isNotEmpty
                        ? Stack(
                            children: [
                              Padding(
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
                                  itemCount: reportList.length,
                                  itemBuilder: (context, index) {
                                    return CustomListTile(
                                      width: width,
                                      titleText:
                                          reportList[index].reportedName ?? '',
                                      subTitle: StyledText(
                                        text: reportList[index].reason ?? '',
                                        maxWidth: width * 0.75,
                                        fontSize: 13,
                                        maxlines: 2,
                                      ),
                                      trailingIcon:
                                          reportList[index].isDelete == false
                                          ? IgnorePointer(
                                              ignoring:
                                                  state.status ==
                                                  DbStatus.deletingReport,
                                              child: IconButton(
                                                onPressed: () {
                                                  dbHandlerBloc.add(
                                                    DeleteReportEvent(
                                                      reportId:
                                                          reportList[index].id!,
                                                    ),
                                                  );
                                                },
                                                icon: Icon(
                                                  Icons.delete,
                                                  color: Colors.red,
                                                  size: 30,
                                                ),
                                              ),
                                            )
                                          : null,
                                    );
                                  },
                                ),
                              ),
                              Visibility(
                                visible:
                                    state.status == DbStatus.deletingReport,
                                child: Positioned(
                                  child: Container(
                                    height: height,
                                    width: width,
                                    color: primaryBackgroundColor,
                                    child: Center(
                                      child: customProgressIndicator(
                                        visible: true,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : const Center(
                            child: SizedBox(
                              height: 20,
                              child: StyledText(text: "No Report History"),
                            ),
                          )
                  : state.status == DbStatus.fetchingReportList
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
}
