import 'dart:convert';

import 'package:http/http.dart' as http;
import '../constants/constants.dart';
import '../constants/session_manager.dart';

class DbOperationRepository {
  SessionManager sessionManager = SessionManager();

  Future<http.Response> getStateList() async {
    final headers = {'accept': 'text/plain'};
    final url = Uri.parse(getStateListAPI);
    final response = await http.get(url, headers: headers);
    return response;
  }

  Future<http.Response> getLanguageList() async {
    final headers = {'accept': 'text/plain'};
    final url = Uri.parse(getLanguageListAPI);
    final response = await http.get(url, headers: headers);
    return response;
  }

  Future<http.Response> getRechargePacksList() async {
    final headers = {'accept': 'text/plain'};
    final url = Uri.parse(getRechargePacksListAPI);
    final response = await http.get(url, headers: headers);
    return response;
  }

  Future<http.Response> getWalletBalance({required String memberId}) async {
    final headers = {'accept': '*/*'};
    final url = Uri.parse('$getWalletBalanceAPI$memberId');
    final response = await http.get(url, headers: headers);
    return response;
  }

  Future<http.Response> getRechargeHistoryList({
    required String memberId,
  }) async {
    final headers = {'accept': '*/*'};
    final url = Uri.parse('$getRechargeHistoryListAPI$memberId');
    final response = await http.get(url, headers: headers);
    return response;
  }

  Future<http.Response> getAvatarList() async {
    final headers = {'accept': '*/*'};
    final url = Uri.parse(getAvatarListAPI);
    final response = await http.get(url, headers: headers);
    return response;
  }

  Future<http.Response> getEmojiList() async {
    final headers = {'accept': '*/*'};
    final url = Uri.parse(getEmojiListAPI);
    final response = await http.get(url, headers: headers);
    return response;
  }

  Future<http.Response> getCallHistoryList({required String memberId}) async {
    final headers = {'accept': '*/*'};
    final url = Uri.parse('$getCallHistoryAPI/$memberId');
    final response = await http.get(url, headers: headers);
    return response;
  }

  Future<http.Response> getReportsList({required String memberId}) async {
    final headers = {'accept': '*/*'};
    final url = Uri.parse('$getReportListAPI/$memberId');
    final response = await http.get(url, headers: headers);
    return response;
  }

  Future<http.Response> updateMemberProfile({
    required num memberId,
    required String userName,
    required String address,
    required String location,
    required String language,
  }) async {
    final headers = {'accept': '*/*', 'Content-Type': 'application/json'};

    final data = {
      "memberId": memberId,
      "displayName": userName,
      "address": address,
      "location": location,
      "languages": language,
    };

    final url = Uri.parse(updateProfileAPI);
    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(data),
    );
    return response;
  }

  Future<http.Response> updateProfilePicture({
    required num memberId,
    required String image,
    required String imageType,
  }) async {
    final headers = {'accept': '*/*', 'Content-Type': 'application/json'};

    final data = {
      "memberId": memberId,
      "profilePictureBase64": image,
      "imageType": imageType,
    };

    final url = Uri.parse(updateProfilePictureAPI);

    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(data),
    );
    return response;
  }

  Future<http.Response> updateMood({
    required num memberId,
    required String image,
    required String imageType,
  }) async {
    final headers = {'accept': '*/*', 'Content-Type': 'application/json'};

    final data = {
      "memberId": memberId,
      "moodBase64": image,
      "imageType": imageType,
    };

    final url = Uri.parse(updateMoodAPI);

    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(data),
    );
    return response;
  }

  Future<http.Response> getTopMemberList({required String memberId}) async {
    final headers = {'accept': 'text/plain'};
    final url = Uri.parse("$getTopMemberListAPI/$memberId");
    final response = await http.get(url, headers: headers);
    return response;
  }

  Future<http.Response> getRandomTopMemberList({
    required String memberId,
  }) async {
    final headers = {'accept': 'text/plain'};

    final url = Uri.parse('$getRandomTopMemberListAPI/$memberId');
    final response = await http.get(url, headers: headers);
    return response;
  }

  Future<http.Response> getActiveMemberList({required String memberId}) async {
    final headers = {'accept': 'text/plain'};
    final url = Uri.parse('$getActiveMemberListAPI/$memberId');
    final res = await http.get(url, headers: headers);
    return res;
  }

  Future<http.Response> addReport({
    required num reporterId,
    required num targeId,
    required String reason,
  }) async {
    final headers = {'accept': '*/*', 'Content-Type': 'application/json'};
    final data = {
      "reporterId": reporterId,
      "reportedId": targeId,
      "reason": reason,
    };
    final url = Uri.parse(addReportAPI);
    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(data),
    );
    return response;
  }

  Future<http.Response> deleteReport({required num reportId}) async {
    final headers = {'accept': '*/*'};

    final url = Uri.parse('$deleteReportAPI/$reportId');

    final response = await http.delete(url, headers: headers);
    return response;
  }
}
