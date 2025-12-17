import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:traders_talk/bloc/AuthBloc/auth_bloc.dart';
import 'package:traders_talk/bloc/DbHandlerBloc/db_handler_bloc.dart';
import 'package:traders_talk/constants/session_manager.dart';
import '../bloc/AuthBloc/auth_event.dart';
import '../bloc/DbHandlerBloc/db_handler_event.dart';
import '../constants/constants.dart';
import '../main.dart';
import '../widgets/widgets.dart';

class UiHelper {
  double getResponsiveFontSize(
    BuildContext context, {
    required double baseFontSize,
  }) {
    const double baseWidth = 360.0;
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double scaleFactor = screenWidth / baseWidth;
    return (baseFontSize * scaleFactor);
  }

  static Future<DateTime?> customDatePicker(
    BuildContext context,
    String hint, {
    required DateTime? initialDate,
    bool blockPastDates = false,
  }) async {
    final DateTime now = DateTime.now();
    final DateTime today = DateTime(now.year, now.month, now.day);
    final DateTime firstSelectableDate = blockPastDates
        ? today
        : DateTime(1920);
    DateTime effectiveInitialDate = initialDate ?? now;
    if (effectiveInitialDate.isBefore(firstSelectableDate)) {
      effectiveInitialDate = firstSelectableDate;
    }
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: effectiveInitialDate,
      firstDate: firstSelectableDate,
      currentDate: DateTime.now(),
      lastDate: DateTime(2101),
      helpText: hint,
      cancelText: 'Cancel',
      confirmText: 'Select',
      errorFormatText: 'Enter valid date',
      errorInvalidText: 'Enter date in valid range',
      fieldLabelText: 'Date',

      fieldHintText: 'Month/Day/Year',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: primaryButtonColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: Colors.black),
            ),
          ),
          child: child!,
        );
      },
    );
    return picked;
  }

  static bool isVideo(String url) {
    final lowercaseUrl = url.toLowerCase();
    return lowercaseUrl.endsWith('.mp4') ||
        lowercaseUrl.endsWith('.mov') ||
        lowercaseUrl.endsWith('.avi') ||
        lowercaseUrl.endsWith('.mkv');
  }

  TimeOfDay? stringToTimeOfDay(String timeString) {
    if (timeString.isEmpty) {
      return null;
    }
    timeString = timeString.trim().toUpperCase();

    int? hour;
    int? minute;

    // Handle 12-hour format (e.g., "2:30 PM", "10:00 AM")
    if (timeString.contains('AM') || timeString.contains('PM')) {
      List<String> parts = timeString.split(' ');
      if (parts.length != 2) return null; // Expects "TIME AM/PM"

      String timePart = parts[0];
      String ampm = parts[1];

      List<String> timeComponents = timePart.split(':');
      if (timeComponents.length != 2) return null; // Expects "HH:MM"

      hour = int.tryParse(timeComponents[0]);
      minute = int.tryParse(timeComponents[1]);

      if (hour == null || minute == null) return null;

      if (ampm == 'PM' && hour < 12) {
        hour += 12;
      } else if (ampm == 'AM' && hour == 12) {
        hour = 0; // 12 AM is 00:00 in 24-hour format
      }
    }
    // Handle 24-hour format (e.g., "14:30", "09:15")
    else if (timeString.contains(':')) {
      List<String> timeComponents = timeString.split(':');
      if (timeComponents.length != 2) return null;

      hour = int.tryParse(timeComponents[0]);
      minute = int.tryParse(timeComponents[1]);

      if (hour == null || minute == null) return null;
    } else {
      return null; // Invalid format
    }

    // Validate hour and minute ranges
    if (hour < 0 || hour > 23 || minute < 0 || minute > 59) {
      return null;
    }

    return TimeOfDay(hour: hour, minute: minute);
  }

  String formatTimeForPassing(TimeOfDay time) {
    String period = 'AM';
    int hour = time.hour;
    if (hour >= 12) {
      period = 'PM';
      if (hour > 12) {
        hour -= 12;
      }
    }
    if (hour == 0) {
      // Handle 12 AM (midnight)
      hour = 12;
    }

    // Pad hour and minute with a leading zero if they are single digits
    String formattedHour = hour.toString().padLeft(2, '0');
    String formattedMinute = time.minute.toString().padLeft(2, '0');

    return '$formattedHour:$formattedMinute $period';
  }

  static String formatTime(TimeOfDay? time) {
    final context = navigatorKey.currentState?.context;
    if (time == null) {
      return 'Not selected';
    }
    return time.format(context!);
  }

  static void showSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 2),
  }) {
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) {
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    final snackBar = SnackBar(
      padding: const EdgeInsets.all(8),
      duration: duration,
      content: StyledText(
        text: message,
        textAlign: TextAlign.center,
        color: Colors.black87,
        fontWeight: FontWeight.w400,
        fontSize: 14,
        maxlines: 2,
      ),
      backgroundColor: primaryBackgroundColor,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99.0)),
      margin: const EdgeInsets.only(bottom: 20.0, left: 40, right: 40),
      elevation: 6.0,
      dismissDirection: DismissDirection.horizontal,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      snackBar,
      snackBarAnimationStyle: AnimationStyle(curve: Curves.bounceInOut),
    );
  }

  static showCustomDialog({
    required Widget title,
    required String approveButtonText,
    required String cancelButtonText,
    required void Function() onApprove,
    required void Function() onReject,
    double buttonRadius = 24,
  }) {
    final context = navigatorKey.currentState?.context;
    if (context == null) {
      return;
    }
    return showDialog(
      context: context,
      useSafeArea: true,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          alignment: Alignment.center,
          backgroundColor: primaryContainerColor,
          shadowColor: textFiledBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
          insetPadding: EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              spacing: 20,
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                title,
                Wrap(
                  runSpacing: 10,
                  spacing: 10,
                  children: [
                    CustomInkWell(
                      onTap: onApprove,
                      borderRadius: buttonRadius,
                      child: RoundedBorderContainer(
                        isShadow: true,
                        containerHeight: 40,
                        containerWidth: 100,
                        backgroundColor: primaryButtonColor,
                        borderRadius: 30,
                        alignment: Alignment.center,
                        child: StyledText(
                          textAlign: TextAlign.center,
                          color: primaryTextBlackColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                          text: approveButtonText,
                        ),
                      ),
                    ),
                    CustomInkWell(
                      onTap: onReject,
                      borderRadius: buttonRadius,
                      child: RoundedBorderContainer(
                        isShadow: true,
                        containerHeight: 40,
                        containerWidth: 100,
                        backgroundColor: primaryButtonColor,
                        borderRadius: buttonRadius,
                        alignment: Alignment.center,
                        child: StyledText(
                          textAlign: TextAlign.center,
                          color: primaryTextBlackColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                          text: cancelButtonText,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static showCustomAlertDialog({
    required Widget title,
    required String buttonText,
    required void Function() onPressed,
    double buttonRadius = 24,
  }) {
    final context = navigatorKey.currentState?.context;
    if (context == null) {
      return;
    }
    showDialog(
      barrierColor: Colors.grey.withValues(alpha: 0.3),
      barrierDismissible: false,
      context: context,
      builder: (context) => PopScope(
        canPop: false,
        child: Dialog(
          alignment: Alignment.center,
          backgroundColor: primaryContainerColor,
          shadowColor: textFiledBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
          insetPadding: EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              spacing: 20,
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                title,
                CustomInkWell(
                  onTap: onPressed,
                  borderRadius: buttonRadius,
                  child: RoundedBorderContainer(
                    isShadow: true,
                    containerHeight: 40,
                    containerWidth: 100,
                    backgroundColor: primaryButtonColor,
                    borderRadius: 30,
                    alignment: Alignment.center,
                    child: StyledText(
                      textAlign: TextAlign.center,
                      color: primaryTextBlackColor,
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                      text: buttonText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String formatCallDuration(num totalSeconds) {
    // Truncate fractional seconds
    final int total = totalSeconds.floor();

    final int hours = total ~/ 3600;
    final int minutes = (total % 3600) ~/ 60;
    final int seconds = total % 60;

    if (hours > 0) {
      final minsPart = '$minutes min${minutes == 1 ? '' : 's'}';
      final secsPart = seconds > 0 ? ' $seconds sec' : '';
      return '$hours hr${hours == 1 ? '' : 's'} $minsPart$secsPart'.trim();
    } else if (minutes > 0) {
      final secsPart = seconds > 0 ? ' $seconds sec' : '';
      return '$minutes min${minutes == 1 ? '' : 's'}$secsPart';
    } else {
      return '$seconds sec';
    }
  }

  static void getStateList() {
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) {
      return;
    }
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
    dbHandlerBloc.add(GetStateListEvent());
  }

  static void getAvatarList() {
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) {
      return;
    }
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
    dbHandlerBloc.add(GetAvatarListEvent());
  }

  static void getEmojiList() {
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) {
      return;
    }
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
    dbHandlerBloc.add(GetEmojiListEvent());
  }

  static void getLanguageList() {
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) {
      return;
    }
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
    dbHandlerBloc.add(GetLanguageListEvent());
  }

  static void getRechargeHistoryList() {
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) {
      return;
    }
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
    AuthBloc authBloc = context.read<AuthBloc>();
    dbHandlerBloc.add(
      GetRechargeHistoryListEvent(
        memberId: authBloc.sessionManager.memberId.toString(),
      ),
    );
  }

  static void getRechargePacksList() {
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) {
      return;
    }
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
    dbHandlerBloc.add(GetRechargePackListEvent());
  }

  static void getCallHistoryList() {
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) {
      return;
    }
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
    AuthBloc authBloc = context.read<AuthBloc>();
    dbHandlerBloc.add(
      GetCallHistoryListEvent(
        memberId: authBloc.sessionManager.memberId.toString(),
      ),
    );
  }

  static void getUserReportList() {
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) {
      return;
    }
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
    AuthBloc authBloc = context.read<AuthBloc>();
    dbHandlerBloc.add(
      GetReportsListEvent(
        memberId: authBloc.sessionManager.memberId.toString(),
      ),
    );
  }

  static void getActiveMemberList() {
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) {
      return;
    }
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
    AuthBloc authBloc = context.read<AuthBloc>();
    dbHandlerBloc.add(
      GetActiveMemberListEvent(
        memberId: authBloc.sessionManager.memberId.toString(),
      ),
    );
  }

  static void getMemberDetails() {
    final context = navigatorKey.currentState?.overlay?.context;
    if (context == null) {
      return;
    }
    DbHandlerBloc dbHandlerBloc = context.read<DbHandlerBloc>();
    AuthBloc authBloc = context.read<AuthBloc>();
    dbHandlerBloc.add(
      GetWalletBalanceEvent(memberId: authBloc.sessionManager.memberId!),
    );
    authBloc.add(
      GetMemberDetailsEvent(memberId: authBloc.sessionManager.memberId!),
    );
    dbHandlerBloc.add(
      GetTopMemberListEvent(memberId: SessionManager().memberId.toString()),
    );
  }
}
