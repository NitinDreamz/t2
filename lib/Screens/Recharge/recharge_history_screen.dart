import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/constants/constants.dart';
import 'package:traders_talk/widgets/widgets.dart';

Widget rechargeHistoryScreenWidget({required double width}) {
  return Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StyledText(
          text: "Recharge History",
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        BlocBuilder<DbHandlerBloc, DbHandlerState>(
          builder: (context, state) {
            if (state.rechargeHistoryModelList != null) {
              if (state.rechargeHistoryModelList!.data!.isNotEmpty) {
                return Expanded(
                  child: ListView.builder(
                    itemCount: state.rechargeHistoryModelList!.data!.length,
                    itemBuilder: (context, index) {
                      final historyList = state.rechargeHistoryModelList!.data;
                      return CustomListTile(
                        width: width,
                        titleText:
                            "${historyList![index].addedMinutes} Minutes",
                        subTitle: StyledText(
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          text: DateFormat("yyyy-MM-dd").format(
                            DateTime.parse(historyList[index].createdDate!),
                          ),
                        ),
                        trailingIcon: SizedBox(
                          width: width * 0.2,
                          child: Row(
                            children: [
                              StyledText(text: "${historyList[index].status}"),
                            ],
                          ),
                        ),
                        leading: Container(
                          width: 59,
                          height: 60,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: primaryButtonColor),
                          ),
                          child: CircleAvatar(
                            radius: 59,
                            backgroundColor: primaryContainerColor,
                            child: StyledText(
                              letterSpacing: 0,
                              lineHeight: 0,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                              text: "₹${historyList[index].amount}",
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              } else {
                return Expanded(
                  child: Center(
                    child: StyledText(
                      text: "No Recharge History",
                      color: hintTextColor,
                      fontSize: 12,
                    ),
                  ),
                );
              }
            } else if (state.status == DbStatus.fetchingRechargeHistoryList) {
              return Center(child: customProgressIndicator(visible: true));
            } else {
              return Expanded(
                child: Center(
                  child: StyledText(
                    text: "No Recharge History",
                    color: hintTextColor,
                    fontSize: 12,
                  ),
                ),
              );
            }
          },
        ),
      ],
    ),
  );
}
