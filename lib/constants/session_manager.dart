import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:traders_talk/models/traders_talk_user.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'constants.dart';

class SessionManager {
  // --- Singleton Setup ---
  static final SessionManager _instance = SessionManager._internal();

  factory SessionManager() => _instance;

  SessionManager._internal();

  // --- Storage Instances ---
  static SharedPreferences? _prefs;
  static const _storage = FlutterSecureStorage();
  static const _uuid = Uuid();

  // --- Keys ---
  static const String _userKey = 'user_id';
  static const String _memberIdKey = 'meber_id';
  static const String _callKey = 'call_id';

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // --- User ID ---
  Future<void> setUser(TradersTalkUser user) async {
    final Map<String, dynamic> userMap = user.toJson();
    final String userJsonString = jsonEncode(userMap);
    await _prefs?.setString(_userKey, userJsonString);
  }

  Future<void> setMemberId({required String memberId}) async {
    await _prefs?.setString(_memberIdKey, memberId);
  }

  Future<void> setCallId({required String callId}) async {
    await _prefs?.setString(_callKey, callId);
  }

  TradersTalkUser? get user {
    final String? userJsonString = _prefs?.getString(_userKey);
    if (userJsonString == null) {
      return null;
    }
    try {
      final Map<String, dynamic> userMap = jsonDecode(userJsonString);
      return TradersTalkUser.fromJson(userMap);
    } catch (e) {
      return null;
    }
  }

  String? get memberId {
    return _prefs?.getString(_memberIdKey);
  }

  String? get callId {
    return _prefs?.getString(_callKey);
  }

  // --- Device UUID (from secure storage) ---
  Future<String> getDeviceUuid() async {
    String? storedUuid = await _storage.read(key: deviceUuidKey);
    if (storedUuid == null) {
      String newUuid = _uuid.v4();
      await _storage.write(key: deviceUuidKey, value: newUuid);
      return newUuid;
    }
    return storedUuid;
  }

  // --- Clear Session ---
  Future<void> clearSession() async {
    await _prefs?.remove(_userKey);
    await _prefs?.remove(_memberIdKey);
  }
}
