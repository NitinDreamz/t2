import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_event.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_state.dart';
import 'package:traders_talk/models/traders_talk_user.dart';
import 'package:traders_talk/network/connection_manager.dart';

import '../../constants/constants.dart';
import '../../constants/session_manager.dart';
import '../../repository/auth_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SessionManager sessionManager;
  final AuthRepository authRepository;

  AuthBloc({required this.sessionManager, required this.authRepository})
    : super(const AuthState()) {
    on<CheckAuthenticationStatus>(_onCheckAuthenticationStatus);
    on<GetMemberDetailsEvent>(_onGetMemberDetailsEvent);
    on<RegisterUserEvent>(_onRegisterUserEvent);
    on<VerifyOTPEvent>(_onVerifyOTPEvent);
    on<UpdateGenderEvent>(_onUpdateGenderEvent);
    on<CompleteProfileEvent>(_onCompleteProfileEvent);
    on<LogoutEvent>(_onLogoutEvent);
    on<ForceLogoutEvent>(_onForceLogoutEvent);
    on<SendFCMToken>(_onSendFCMToken);
  }

  _onGetMemberDetailsEvent(
    GetMemberDetailsEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            authStatus: AuthStatus.errorInFetchingMemberDetails,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == AuthStatus.fetchingMemberDetails) {
          return;
        }
        emit(state.copyWith(authStatus: AuthStatus.fetchingMemberDetails));
        final response = await AuthRepository().getMemberDetails(
          memberId: event.memberId,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          await sessionManager.setUser(
            TradersTalkUser.fromJson(responseBody['data']),
          );
          emit(
            state.copyWith(
              authStatus: AuthStatus.memberDetailsFetched,
              user: TradersTalkUser.fromJson(responseBody['data']),
            ),
          );
        } else {
          emit(
            state.copyWith(
              authStatus: AuthStatus.errorInFetchingMemberDetails,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          authStatus: AuthStatus.errorInFetchingMemberDetails,
          responseMessage: 'Something went wrong',
        ),
      );
    }
  }

  _onRegisterUserEvent(RegisterUserEvent event, Emitter<AuthState> emit) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            authStatus: AuthStatus.errorInRegisteringUser,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == AuthStatus.registeringUser) {
          return;
        }
        emit(state.copyWith(authStatus: AuthStatus.registeringUser));
        final response = await authRepository.registerUser(
          mobileNo: event.mobileNo,
          deviceId: event.deviceId,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              authStatus: AuthStatus.otpSentSuccessfully,
              mobileNo: event.mobileNo,
            ),
          );
        } else {
          emit(
            state.copyWith(
              authStatus: AuthStatus.errorInRegisteringUser,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          authStatus: AuthStatus.errorInRegisteringUser,
          responseMessage: "Something went wrong",
        ),
      );
    }
  }

  _onVerifyOTPEvent(VerifyOTPEvent event, Emitter<AuthState> emit) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            authStatus: AuthStatus.errorInVerifyingOtp,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == AuthStatus.verifyingOtp) {
          return;
        }
        emit(state.copyWith(authStatus: AuthStatus.verifyingOtp));
        final response = await authRepository.verifyOtp(
          mobileNo: event.mobileNo,
          otp: event.otp,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          await sessionManager.setMemberId(
            memberId: responseBody['data']['memberId'].toString(),
          );
          emit(
            state.copyWith(
              authStatus: AuthStatus.otpVerified,
              memberId: responseBody['data']['memberId'].toString(),
              isAlreadyRegistered: responseBody['data']['isAlreadyRegister'],
            ),
          );
        } else {
          emit(
            state.copyWith(
              authStatus: AuthStatus.errorInVerifyingOtp,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          authStatus: AuthStatus.errorInRegisteringUser,
          responseMessage: "Something went wrong",
        ),
      );
    }
  }

  _onCheckAuthenticationStatus(
    CheckAuthenticationStatus event,
    Emitter<AuthState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            authStatus: AuthStatus.errorInAuthenticatingUser,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == AuthStatus.authenticatingUser) {
          return;
        }
        emit(state.copyWith(authStatus: AuthStatus.authenticatingUser));
        if (sessionManager.user != null && sessionManager.memberId != null) {
          emit(
            state.copyWith(
              authStatus: AuthStatus.authenticated,
              user: sessionManager.user,
            ),
          );
        } else {
          emit(state.copyWith(authStatus: AuthStatus.unauthenticated));
        }
      }
    } catch (error) {
      emit(state.copyWith(authStatus: AuthStatus.errorInAuthenticatingUser));
    }
  }

  _onUpdateGenderEvent(UpdateGenderEvent event, Emitter<AuthState> emit) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            authStatus: AuthStatus.errorInUpdatingGender,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == AuthStatus.updatingGender) {
          return;
        }
        emit(state.copyWith(authStatus: AuthStatus.updatingGender));
        final response = await authRepository.updateGender(
          mobileNo: event.mobileNo,
          gender: event.gender,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(state.copyWith(authStatus: AuthStatus.genderUpdated));
        } else {
          emit(
            state.copyWith(
              authStatus: AuthStatus.errorInUpdatingGender,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          authStatus: AuthStatus.errorInUpdatingGender,
          responseMessage: "Something went wrong",
        ),
      );
    }
  }

  _onCompleteProfileEvent(
    CompleteProfileEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            authStatus: AuthStatus.errorInCompletingProfile,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == AuthStatus.completingProfile) {
          return;
        }
        emit(state.copyWith(authStatus: AuthStatus.completingProfile));
        final response = await authRepository.completeProfile(
          mobileNo: event.mobileNo,
          name: event.name,
          userName: event.userName,
          birthDate: event.birthDate,
          image: event.image,
          state: event.state,
          city: event.city,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(state.copyWith(authStatus: AuthStatus.profileCompleted));
        } else {
          emit(
            state.copyWith(
              authStatus: AuthStatus.errorInCompletingProfile,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          authStatus: AuthStatus.errorInCompletingProfile,
          responseMessage: "Something went wrong",
        ),
      );
    }
  }

  _onLogoutEvent(LogoutEvent event, Emitter<AuthState> emit) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            authStatus: AuthStatus.errorInLoggingOut,
            responseMessage: "No internet connection",
          ),
        );
      } else {
        if (state.status == AuthStatus.loggingOut) {
          return;
        }
        emit(state.copyWith(authStatus: AuthStatus.loggingOut));
        final response = await authRepository.logOutUser(
          mobileNo: event.mobileNo,
          memberId: event.memberId,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              user: null,
              authStatus: AuthStatus.unauthenticated,
              responseMessage: responseBody['message'],
            ),
          );
        } else {}
      }
    } catch (error) {
      emit(
        state.copyWith(
          authStatus: AuthStatus.errorInLoggingOut,
          responseMessage: "Something went wrong",
        ),
      );
    }
  }

  _onForceLogoutEvent(ForceLogoutEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(authStatus: AuthStatus.unauthenticated, user: null));
  }

  _onSendFCMToken(SendFCMToken event, Emitter<AuthState> emit) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        emit(
          state.copyWith(
            authStatus: AuthStatus.errorInSendingFcmToken,
            responseMessage: "No Internet Connection",
          ),
        );
      } else {
        if (state.status == AuthStatus.sendingFcmToken) {
          return;
        }
        emit(state.copyWith(authStatus: AuthStatus.sendingFcmToken));
        final response = await AuthRepository().sendFCMToken(
          userId: event.userId,
          fcmToken: event.fcmToken,
        );
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        if (response.statusCode == 200) {
          emit(
            state.copyWith(
              authStatus: AuthStatus.fcmTokenSent,
              responseMessage: responseBody['message'],
            ),
          );
        } else {
          emit(
            state.copyWith(
              authStatus: AuthStatus.errorInSendingFcmToken,
              responseMessage: responseBody['message'],
            ),
          );
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          authStatus: AuthStatus.errorInSendingFcmToken,
          responseMessage: "Something went wrong",
        ),
      );
    }
  }
}
