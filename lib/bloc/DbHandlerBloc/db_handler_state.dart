import 'package:equatable/equatable.dart';
import 'package:traders_talk/models/Call/call_history_response_model.dart';
import 'package:traders_talk/models/Recharge/recharge_history_model_list.dart';
import 'package:traders_talk/models/Recharge/recharge_packs_model_list.dart';
import 'package:traders_talk/models/active_member_list_response_model.dart';
import 'package:traders_talk/models/avatar_response_list.dart';
import 'package:traders_talk/models/emoji_response_list.dart';
import 'package:traders_talk/models/language_list_response_model.dart';
import 'package:traders_talk/models/report_list_response_model.dart';
import 'package:traders_talk/models/state_list_response_model.dart';
import '../../constants/constants.dart';
import '../../models/Top_Member_List_Response_Model.dart';
import '../../models/random_top_member_list_response_model.dart';

class DbHandlerState extends Equatable {
  final String? walletBalance;
  final String? walletMinutes;
  final String? responseMessage;
  final DbStatus status;
  final StateListResponseModel? stateListResponseModel;
  final LanguageListResponseModel? languageListResponseModel;
  final RechargeHistoryModelList? rechargeHistoryModelList;
  final RechargePacksModelList? rechargePacksModelList;
  final AvatarResponseList? avatarResponseList;
  final EmojiResponseList? emojiResponseList;
  final TopMemberListResponseModel? topMemberListResponseModel;
  final RandomTopMemberListResponseModel? randomTopMemberListResponseModel;
  final CallHistoryResponseModel? callHistoryResponseModel;
  final ActiveMemberListResponseModel? activeMemberListResponseModel;
  final ReportListResponseModel? reportListResponseModel;

  const DbHandlerState({
    this.walletBalance,
    this.walletMinutes,
    this.status = DbStatus.initial,
    this.responseMessage,
    this.stateListResponseModel,
    this.languageListResponseModel,
    this.rechargeHistoryModelList,
    this.rechargePacksModelList,
    this.avatarResponseList,
    this.emojiResponseList,
    this.topMemberListResponseModel,
    this.randomTopMemberListResponseModel,
    this.callHistoryResponseModel,
    this.activeMemberListResponseModel,
    this.reportListResponseModel,
  });

  @override
  List<Object?> get props =>
      [
        walletBalance,
        status,
        responseMessage,
        walletMinutes,
        stateListResponseModel,
        languageListResponseModel,
        rechargeHistoryModelList,
        rechargePacksModelList,
        avatarResponseList,
        emojiResponseList,
        topMemberListResponseModel,
        randomTopMemberListResponseModel,
        callHistoryResponseModel,
        activeMemberListResponseModel,
        reportListResponseModel,
      ];

  DbHandlerState copyWith({
    String? walletBalance,
    DbStatus? status,
    String? responseMessage,
    String? walletMinutes,
    StateListResponseModel? stateListResponseModel,
    LanguageListResponseModel? languageListResponseModel,
    RechargeHistoryModelList? rechargeHistoryModelList,
    RechargePacksModelList? rechargePacksModelList,
    AvatarResponseList? avatarResponseList,
    EmojiResponseList? emojiResponseList,
    TopMemberListResponseModel? topMemberListResponseModel,
    RandomTopMemberListResponseModel? randomTopMemberListResponseModel,
    CallHistoryResponseModel? callHistoryResponseModel,
    ActiveMemberListResponseModel? activeMemberListResponseModel,
    ReportListResponseModel? reportListResponseModel,
  }) {
    return DbHandlerState(
      walletBalance: walletBalance ?? this.walletBalance,
      status: status ?? this.status,
      responseMessage: responseMessage ?? this.responseMessage,
      walletMinutes: walletMinutes ?? this.walletMinutes,
      stateListResponseModel:
      stateListResponseModel ?? this.stateListResponseModel,
      languageListResponseModel:
      languageListResponseModel ?? this.languageListResponseModel,
      rechargeHistoryModelList:
      rechargeHistoryModelList ?? this.rechargeHistoryModelList,
      rechargePacksModelList:
      rechargePacksModelList ?? this.rechargePacksModelList,
      avatarResponseList: avatarResponseList ?? this.avatarResponseList,
      emojiResponseList: emojiResponseList ?? this.emojiResponseList,
      topMemberListResponseModel:
      topMemberListResponseModel ?? this.topMemberListResponseModel,
      randomTopMemberListResponseModel:
      randomTopMemberListResponseModel ??
          this.randomTopMemberListResponseModel,
      callHistoryResponseModel:
      callHistoryResponseModel ?? this.callHistoryResponseModel,
      activeMemberListResponseModel: activeMemberListResponseModel ??
          this.activeMemberListResponseModel,
      reportListResponseModel: reportListResponseModel ??
          this.reportListResponseModel,
    );
  }
}
