import 'dart:ui';

import 'package:flutter/material.dart';

const Color primaryBackgroundColor = Color(0xffF3F3F3);
const Color primaryTextBlackColor = Color(0xff000000);
const Color primaryContainerColor = Color(0xffFFFFFF);
const Color primaryButtonColor = Color(0xff77F1D5);
const Color primaryBorderColor = Color(0xff77F1D5);
const Color textFiledBackgroundColor = Color(0xffF0F0F0);
const Color unSelectedTextColor = Color(0xffD1D1D1);
const Color hintTextColor = Color(0xffC0C0C0);
const Color textButtonColor = Color(0xff0482F8);

// app
const String appUrl = 'https://traderstalk.in';

//Fonts
const String poppinsFont = 'assets/fonts/Poppins-Regular.ttf';
const String poppinsBoldFont = 'assets/fonts/Poppins-Bold.ttf';

//Constants
const String agoraAppId = '5425ea1458634244afcc4426f152aead';

const String sIsLoggedInKey = 'isLoggedIn';
const String sUserId = 'userId';
const String sAccessToken = 'accessToken';
const deviceUuidKey = 'app_device_uuid';

//Enums
enum AuthStatus {
  unauthenticated,
  authenticated,
  unknown,
  initial,
  registeringUser,
  errorInRegisteringUser,
  otpSentSuccessfully,
  logging,
  loggedIn,
  errorInLogging,
  loggedOut,
  loggingOut,
  errorInLoggingOut,
  userDetailsFetched,
  errorInFetchingUserDetails,
  fetchingUserDetails,
  authenticatingUser,
  errorInAuthenticatingUser,
  verifyingOtp,
  errorInVerifyingOtp,
  otpVerified,
  updatingGender,
  genderUpdated,
  errorInUpdatingGender,
  completingProfile,
  profileCompleted,
  errorInCompletingProfile,
  fetchingMemberDetails,
  errorInFetchingMemberDetails,
  memberDetailsFetched,
  sendingFcmToken,
  fcmTokenSent,
  errorInSendingFcmToken,
}

enum DbStatus {
  initial,
  fetchingWalletBalance,
  errorInFetchingWalletBalance,
  walletBalanceFetched,
  fetchingStateList,
  errorInFetchingStateList,
  stateListFetched,
  fetchingLanguageList,
  errorInFetchingLanguageList,
  languageListFetched,
  fetchingRechargeHistoryList,
  errorInFetchingRechargeHistoryList,
  rechargeHistoryListFetched,
  fetchingRechargePacks,
  rechargePacksListFetched,
  errorInFetchingRechargePackList,
  updatingProfile,
  errorInUpdatingProfile,
  profileUpdated,
  fetchingAvatarList,
  avatarListFetched,
  errorInFetchingAvatarList,
  fetchingEmojiList,
  emojiListFetched,
  errorInFetchingEmojiList,
  updatingProfilePicture,
  errorInUpdatingProfilePicture,
  profilePictureUpdated,
  updatingMood,
  errorInUpdatingMood,
  moodUpdated,
  fetchingTopMemberList,
  errorInFetchingTopMemberList,
  topMemberListFetched,
  fetchingTopRandomList,
  topRandomListFetched,
  errorInFetchingTopRandomList,
  fetchingCallHistoryList,
  errorInFetchingCallHistoryList,
  callHistoryListFetched,
  fetchingActiveMemberList,
  activeMembersListFetched,
  errorInFetchingActiveMemberList,
  fetchingReportList,
  errorInFetchingReportList,
  reportListFetched,
  deletingReport,
  errorInDeletingReport,
  reportDeleted,
  addingReport,
  errorInAddingReport,
  reportAddedSuccessfully,
}

enum CallState {
  idle,
  connecting,
  connected,
  disconnected,
  failed,
  rejected,
  cancelled,
  remoteUserJoined,
  none,
  callRejected,
  callCancelled,
  missedCall,
}

// API
const String registerUserAPI = 'http://198.38.87.45:509/api/Members/register';
const String logoutAPI = 'http://198.38.87.45:509/api/Members/member-logout';
const String verifyOtpAPI = 'http://198.38.87.45:509/api/Members/verify-otp';
const String verifyPaymentAPI =
    'http://198.38.87.45:509/api/Razorpay/verify-payment';

//GET
const String getWalletBalanceAPI =
    'http://198.38.87.45:509/api/Members/wallet-balance/';
const String getStateListAPI = 'http://198.38.87.45:509/api/Members/statelist';
const String getLanguageListAPI =
    'http://198.38.87.45:509/api/Members/languageslist';
const String getRechargeHistoryListAPI =
    'http://198.38.87.45:509/api/RechargeHistory/member/';
const String getRechargePacksListAPI =
    'http://198.38.87.45:509/api/RechargePacks';
const String getAgoraTokenAPI = 'http://198.38.87.45:509/api/Agora/token';
const String getMemberDetailsAPI =
    'http://198.38.87.45:509/api/Members/Get-member-details/';
const String getAvatarListAPI = 'http://198.38.87.45:509/api/Avatar/list';
const String getEmojiListAPI = 'http://198.38.87.45:509/api/Emoij/list';
const String getTopMemberListAPI =
    'http://198.38.87.45:509/api/Members/toptenmemberlist';
const String getRandomTopMemberListAPI =
    'http://198.38.87.45:509/api/Members/randomtoptenmemberlist';
const String getCallHistoryAPI =
    'http://198.38.87.45:509/api/Calls/get-by-member';
const String getActiveMemberListAPI =
    'http://198.38.87.45:509/api/Members/top-50-active-members';
const String getReportListAPI =
    'http://198.38.87.45:509/api/Reports/get-by-member';

//ADD
const String addCallAPI = 'http://198.38.87.45:509/api/Calls/add';
const String endCallAPI = 'http://198.38.87.45:509/api/Calls/end-call';
const String acceptCallAPI = 'http://198.38.87.45:509/api/Calls/accept-call';
const String addReportAPI = 'http://198.38.87.45:509/api/Reports/add';


const String sendFCMTokenAPI =
    'http://198.38.87.45:509/api/Members/update-token';
const String createRazorpayOrderAPI =
    'http://198.38.87.45:509/api/Razorpay/create-order';

//UPDATE
const String updateGenderAPI =
    'http://198.38.87.45:509/api/Members/update-gender';
const String completeProfileAPI =
    "http://198.38.87.45:509/api/Members/complete-profile";
const String updateProfileAPI =
    'http://198.38.87.45:509/api/Members/update-profile';
const String updateProfilePictureAPI =
    'http://198.38.87.45:509/api/Members/update-profile-picture';
const String updateMoodAPI = 'http://198.38.87.45:509/api/Members/update-mood';

//UPLOAD

//DELETE
const String deleteReportAPI = 'http://198.38.87.45:509/api/Reports/delete';
