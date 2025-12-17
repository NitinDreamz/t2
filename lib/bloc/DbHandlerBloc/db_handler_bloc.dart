import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_event.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/models/Call/call_history_response_model.dart';
import 'package:traders_talk/models/Recharge/recharge_history_model_list.dart';
import 'package:traders_talk/models/Recharge/recharge_packs_model_list.dart';
import 'package:traders_talk/models/Top_Member_List_Response_Model.dart';
import 'package:traders_talk/models/active_member_list_response_model.dart';
import 'package:traders_talk/models/avatar_response_list.dart';
import 'package:traders_talk/models/emoji_response_list.dart';
import 'package:traders_talk/models/language_list_response_model.dart';
import 'package:traders_talk/models/state_list_response_model.dart';
import 'package:traders_talk/repository/db_repository.dart';

import '../../constants/constants.dart';
import '../../constants/session_manager.dart';
import '../../models/random_top_member_list_response_model.dart';
import '../../models/report_list_response_model.dart';
import '../../network/connection_manager.dart';

class DbHandlerBloc extends Bloc<DbHandlerEvent, DbHandlerState> {
  final SessionManager sessionManager;
  final DbOperationRepository dbOperationRepository = DbOperationRepository();

  DbHandlerBloc({required this.sessionManager}) : super(DbHandlerState()) {
    //Get
    on<GetWalletBalanceEvent>(_onGetWalletBalance);
    on<GetTopMemberListEvent>(_onGetTopMemberListEvent);
    on<GetActiveMemberListEvent>(_onGetActiveMemberListEvent);
    on<GetRandomTopMemberListEvent>(_onGetRandomTopMemberListEvent);
    on<GetRechargeHistoryListEvent>(_onGetRechargeHistoryListEvent);
    on<GetStateListEvent>(_onGetStateListEvent);
    on<GetLanguageListEvent>(_onGetLanguageListEvent);
    on<GetRechargePackListEvent>(_onGetRechargePackListEvent);
    on<GetAvatarListEvent>(_onGetAvatarListEvent);
    on<GetEmojiListEvent>(_onGetEmojiListEvent);
    on<GetCallHistoryListEvent>(_onGetCallHistoryListEvent);
    on<GetReportsListEvent>(_onGetReportsListEvent);

    //ADD
    on<AddReportEvent>(_onAddReportEvent);

    //Delete
    on<DeleteReportEvent>(_onDeleteReportEvent);

    //Update
    on<UpdateMemberProfileEvent>(_onUpdateMemberProfileEvent);
    on<UpdateProfilePictureEvent>(_onUpdateProfilePictureEvent);
    on<UpdateMoodEvent>(_onUpdateMoodEvent);
  }

  _onGetWalletBalance(
    GetWalletBalanceEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInFetchingWalletBalance,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.fetchingWalletBalance) {
          return;
        }
        emit(state.copyWith(status: DbStatus.fetchingWalletBalance));
        final response = await DbOperationRepository().getWalletBalance(
          memberId: event.memberId,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.walletBalanceFetched,
              walletBalance: responseBody['data']["balanceAmount"].toString(),
              walletMinutes:
                  "${responseBody['data']["remainingMinutes"].toString()}m ${responseBody['data']["remainingSeconds"].toString()}s",
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInFetchingWalletBalance,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInFetchingWalletBalance,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onGetTopMemberListEvent(
    GetTopMemberListEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInFetchingTopMemberList,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.fetchingTopMemberList) {
          return;
        }
        emit(state.copyWith(status: DbStatus.fetchingTopMemberList));
        final response = await DbOperationRepository().getTopMemberList(
          memberId: event.memberId,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.topMemberListFetched,
              topMemberListResponseModel: TopMemberListResponseModel.fromJson(
                responseBody,
              ),
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInFetchingTopMemberList,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInFetchingTopMemberList,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onGetActiveMemberListEvent(
    GetActiveMemberListEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInFetchingActiveMemberList,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.fetchingActiveMemberList) {
          return;
        }
        emit(state.copyWith(status: DbStatus.fetchingActiveMemberList));
        final response = await DbOperationRepository().getActiveMemberList(
          memberId: event.memberId,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.activeMembersListFetched,
              activeMemberListResponseModel:
                  ActiveMemberListResponseModel.fromJson(responseBody),
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInFetchingActiveMemberList,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInFetchingActiveMemberList,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onGetRandomTopMemberListEvent(
    GetRandomTopMemberListEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInFetchingTopRandomList,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.fetchingTopRandomList) {
          return;
        }
        emit(state.copyWith(status: DbStatus.fetchingTopRandomList));
        final response = await DbOperationRepository().getRandomTopMemberList(
          memberId: event.memberId,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.topRandomListFetched,
              randomTopMemberListResponseModel:
                  RandomTopMemberListResponseModel.fromJson(responseBody),
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInFetchingTopRandomList,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInFetchingTopRandomList,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onGetRechargeHistoryListEvent(
    GetRechargeHistoryListEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInFetchingRechargeHistoryList,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.fetchingRechargeHistoryList) {
          return;
        }
        emit(state.copyWith(status: DbStatus.fetchingRechargeHistoryList));
        final response = await DbOperationRepository().getRechargeHistoryList(
          memberId: event.memberId,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.rechargeHistoryListFetched,
              rechargeHistoryModelList: RechargeHistoryModelList.fromJson(
                responseBody,
              ),
              responseMessage: responseBody['message'],
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInFetchingRechargeHistoryList,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInFetchingRechargeHistoryList,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onGetStateListEvent(
    GetStateListEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInFetchingStateList,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.fetchingStateList) {
          return;
        }
        emit(state.copyWith(status: DbStatus.fetchingStateList));
        final response = await DbOperationRepository().getStateList();
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.stateListFetched,
              stateListResponseModel: StateListResponseModel.fromJson(
                responseBody,
              ),
              responseMessage: responseBody['message'],
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInFetchingStateList,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInFetchingStateList,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onGetReportsListEvent(
    GetReportsListEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInFetchingReportList,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.fetchingReportList) {
          return;
        }
        emit(state.copyWith(status: DbStatus.fetchingReportList));
        final response = await DbOperationRepository().getReportsList(
          memberId: event.memberId,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.reportListFetched,
              reportListResponseModel: ReportListResponseModel.fromJson(
                responseBody,
              ),
              responseMessage: responseBody['message'],
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInFetchingReportList,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInFetchingReportList,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onGetAvatarListEvent(
    GetAvatarListEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInFetchingAvatarList,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.fetchingAvatarList) {
          return;
        }
        emit(state.copyWith(status: DbStatus.fetchingAvatarList));
        final response = await DbOperationRepository().getAvatarList();
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.avatarListFetched,
              avatarResponseList: AvatarResponseList.fromJson(responseBody),
              responseMessage: responseBody['message'],
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInFetchingAvatarList,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInFetchingAvatarList,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onGetEmojiListEvent(
    GetEmojiListEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInFetchingEmojiList,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.fetchingEmojiList) {
          return;
        }
        emit(state.copyWith(status: DbStatus.fetchingEmojiList));
        final response = await DbOperationRepository().getEmojiList();
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.emojiListFetched,
              emojiResponseList: EmojiResponseList.fromJson(responseBody),
              responseMessage: responseBody['message'],
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInFetchingEmojiList,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInFetchingEmojiList,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onGetLanguageListEvent(
    GetLanguageListEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInFetchingLanguageList,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.fetchingLanguageList) {
          return;
        }
        emit(state.copyWith(status: DbStatus.fetchingLanguageList));
        final response = await DbOperationRepository().getLanguageList();
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.languageListFetched,
              languageListResponseModel: LanguageListResponseModel.fromJson(
                responseBody,
              ),
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInFetchingLanguageList,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInFetchingLanguageList,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onGetRechargePackListEvent(
    GetRechargePackListEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInFetchingRechargePackList,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.fetchingRechargePacks) {
          return;
        }
        emit(state.copyWith(status: DbStatus.fetchingRechargePacks));
        final response = await DbOperationRepository().getRechargePacksList();
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.rechargePacksListFetched,
              rechargePacksModelList: RechargePacksModelList.fromJson(
                responseBody,
              ),
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInFetchingRechargePackList,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInFetchingRechargePackList,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onGetCallHistoryListEvent(
    GetCallHistoryListEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInFetchingCallHistoryList,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.fetchingCallHistoryList) {
          return;
        }
        emit(state.copyWith(status: DbStatus.fetchingCallHistoryList));
        final response = await DbOperationRepository().getCallHistoryList(
          memberId: event.memberId,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.callHistoryListFetched,
              callHistoryResponseModel: CallHistoryResponseModel.fromJson(
                responseBody,
              ),
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInFetchingCallHistoryList,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInFetchingCallHistoryList,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onUpdateMemberProfileEvent(
    UpdateMemberProfileEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInUpdatingProfile,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.updatingProfile) {
          return;
        }
        emit(state.copyWith(status: DbStatus.updatingProfile));
        final response = await DbOperationRepository().updateMemberProfile(
          memberId: event.memberId,
          userName: event.userName,
          address: event.address,
          language: event.language,
          location: event.location,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.profileUpdated,
              responseMessage: 'Profile Updated Successfully',
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInUpdatingProfile,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInUpdatingProfile,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onUpdateProfilePictureEvent(
    UpdateProfilePictureEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInUpdatingProfilePicture,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.updatingProfilePicture) {
          return;
        }
        emit(state.copyWith(status: DbStatus.updatingProfilePicture));
        final response = await DbOperationRepository().updateProfilePicture(
          memberId: event.memberId,
          image: event.image,
          imageType: event.imageType,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.profilePictureUpdated,
              responseMessage: responseBody['message'],
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInUpdatingProfilePicture,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInUpdatingProfilePicture,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onUpdateMoodEvent(
    UpdateMoodEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInUpdatingMood,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.updatingMood) {
          return;
        }
        emit(state.copyWith(status: DbStatus.updatingMood));
        final response = await DbOperationRepository().updateMood(
          memberId: event.memberId,
          image: event.image,
          imageType: event.imageType,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.moodUpdated,
              responseMessage: responseBody['message'],
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInUpdatingMood,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInUpdatingMood,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onAddReportEvent(AddReportEvent event, Emitter<DbHandlerState> emit) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInAddingReport,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.addingReport) {
          return;
        }
        emit(state.copyWith(status: DbStatus.addingReport));
        final response = await DbOperationRepository().addReport(
          reason: event.reason,
          reporterId: event.reporterId,
          targeId: event.targetId,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.reportAddedSuccessfully,
              responseMessage: responseBody['message'],
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInAddingReport,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInAddingReport,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onDeleteReportEvent(
    DeleteReportEvent event,
    Emitter<DbHandlerState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            status: DbStatus.errorInDeletingReport,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == DbStatus.deletingReport) {
          return;
        }
        emit(state.copyWith(status: DbStatus.deletingReport));
        final response = await DbOperationRepository().deleteReport(
          reportId: event.reportId,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              status: DbStatus.reportDeleted,
              responseMessage: responseBody['message'],
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: DbStatus.errorInDeletingReport,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          status: DbStatus.errorInDeletingReport,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }
}
