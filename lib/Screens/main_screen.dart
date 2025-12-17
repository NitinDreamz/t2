import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/Screens/screens.dart';
import 'package:traders_talk/Services/call_service.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_state.dart';
import 'package:traders_talk/constants/constants.dart';
import 'package:traders_talk/network/connection_manager.dart';
import 'package:traders_talk/repository/auth_repository.dart';
import 'package:traders_talk/util/ui_helper.dart';
import 'package:traders_talk/widgets/widgets.dart';
import '../bloc/AuthBloc/auth_bloc.dart';
import '../bloc/AuthBloc/auth_state.dart';

import '../constants/session_manager.dart';
import '../util/assets.dart';
import '../util/providers/navigation_provider.dart';
import 'Auth/login_screen.dart';
import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  StreamSubscription? _callStateSubscription;

  @override
  void initState() {
    _initializeAndSetupFCM();
    _callStateSubscription = CallService.instance.agoraService.callStateStream
        .listen((CallState state) {
          if (state == CallState.missedCall ||
              state == CallState.callRejected) {
            UiHelper.getCallHistoryList();
          }
        });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      UiHelper.getMemberDetails();
    });
    checkConnection();
    super.initState();
  }

  @override
  void dispose() {
    _callStateSubscription?.cancel();
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  Future<void> checkConnection() async {
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) async {
      if (await ConnectionManager.isConnected()) {
        _initializeAndSetupFCM();
        UiHelper.getMemberDetails();
      }
    });
  }

  void _onTabTapped(int index) {
    context.read<NavigationProvider>().changeIndex(index);
  }

  Future<void> _initializeAndSetupFCM() async {
    final fcmToken = await FirebaseMessaging.instance.getToken();
    final userId = SessionManager().memberId;
    if (fcmToken != null && userId != null) {
      await AuthRepository().sendFCMToken(
        userId: int.parse(userId),
        fcmToken: fcmToken,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final navigationProvider = context.watch<NavigationProvider>();
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;

    final List<Widget> pages = [
      const HomeScreen(),
      const RechargeScreen(),
      const HistoryScreen(),
    ];

    return SafeArea(
      child: Scaffold(
        backgroundColor: primaryBackgroundColor,
        bottomNavigationBar: customBottomNavigationBar(),
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state.status == AuthStatus.errorInFetchingMemberDetails ||
                state.status == AuthStatus.errorInLoggingOut) {
              UiHelper.showSnackBar(state.responseMessage ?? 'Error');
            } else if (state.status == AuthStatus.unauthenticated) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            }
          },
          builder: (context, state) => FutureBuilder<bool>(
            future: ConnectionManager.isConnected(),
            builder: (context, snapshot) {
              if (snapshot.hasData && snapshot.data == true) {
                return BlocBuilder<DbHandlerBloc, DbHandlerState>(
                  builder: (context, dbState) => Stack(
                    children: [
                      IndexedStack(
                        index: navigationProvider.selectedIndex,
                        children: pages,
                      ),
                      Visibility(
                        visible:
                            state.status == AuthStatus.fetchingMemberDetails ||
                            dbState.status == DbStatus.fetchingWalletBalance ||
                            dbState.status == DbStatus.fetchingTopMemberList,
                        child: Container(
                          color: textFiledBackgroundColor,
                          alignment: Alignment.center,
                          height: height,
                          width: width,
                          child: customProgressIndicator(visible: true),
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return Container(
                  color: textFiledBackgroundColor,
                  alignment: Alignment.center,
                  height: height,
                  width: width,
                  child: customProgressIndicator(visible: true),
                );
              }
            },
          ),
        ),
      ),
    );
  }

  Widget customBottomNavigationBar() {
    final navigationProvider = context.watch<NavigationProvider>();
    const double iconSize = 28.0;

    // Helper function to build a navigation item with consistent sizing
    BottomNavigationBarItem buildNavItem({
      required String assetPath,
      required String label,
    }) {
      return BottomNavigationBarItem(
        icon: SizedBox(
          width: iconSize,
          height: iconSize,
          child: Image.asset(assetPath), // The unselected icon
        ),
        activeIcon: SizedBox(
          width: iconSize,
          height: iconSize,
          child: Image.asset(
            assetPath,
            color: Colors.black,
          ), // The active icon, tinted black
        ),
        label: label,
      );
    }

    return Container(
      height: 100,
      decoration: const ShapeDecoration(
        color: primaryButtonColor, // Main background color
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x1C000000),
            blurRadius: 4,
            offset: Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        child: BottomNavigationBar(
          currentIndex: navigationProvider.selectedIndex,
          onTap: _onTabTapped,
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.white,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          showSelectedLabels: true,
          showUnselectedLabels: true,

          items: [
            // Use the helper for all items to ensure consistency
            const BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            buildNavItem(assetPath: Assets.rechargeIcon, label: "Recharge"),
            buildNavItem(assetPath: Assets.historyIcon, label: "History"),
          ],
        ),
      ),
    );
  }
}
