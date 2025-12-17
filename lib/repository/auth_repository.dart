import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:traders_talk/network/file_handler.dart';
import '../constants/constants.dart';

class AuthRepository {
  Future<http.Response> logOutUser({
    required String mobileNo,
    required int memberId,
  }) async {
    final headers = {'accept': '*/*', 'Content-Type': 'application/json'};

    final data = {"memberId": memberId, "mobileNo": mobileNo};

    final url = Uri.parse(logoutAPI);
    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(data),
    );
    return response;
  }

  Future<http.Response> registerUser({
    required String mobileNo,
    required String deviceId,
  }) async {
    final headers = {'accept': '*/*', 'Content-Type': 'application/json'};

    final data = {"mobileNo": mobileNo, "deviceId": deviceId};

    final url = Uri.parse(registerUserAPI);

    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(data),
    );
    return response;
  }

  Future<http.Response> verifyOtp({
    required String mobileNo,
    required String otp,
  }) async {
    final headers = {'accept': '*/*', 'Content-Type': 'application/json'};

    final data = {"mobileNo": mobileNo, "otp": otp};

    final url = Uri.parse(verifyOtpAPI);

    final res = await http.post(url, headers: headers, body: jsonEncode(data));
    return res;
  }

  Future<http.Response> updateGender({
    required String mobileNo,
    required String gender,
  }) async {
    final headers = {'accept': '*/*', 'Content-Type': 'application/json'};

    final data = {"mobileNo": mobileNo, "gender": gender};

    final url = Uri.parse(updateGenderAPI);
    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(data),
    );
    return response;
  }

  Future<http.Response> completeProfile({
    required String mobileNo,
    required name,
    required String userName,
    required String birthDate,
    FileWithStatus? image,
    required String state,
    required city,
  }) async {
    String? fileType;
    String? base64String;
    if (image != null && image.file != null) {
      final File finalFile = File(image.file!.filePath);
      List<int> fileBytes = await finalFile.readAsBytes();
      fileType = p.extension(finalFile.path).substring(1);
      base64String = base64Encode(fileBytes);
    }
    final headers = {'accept': '*/*', 'Content-Type': 'application/json'};

    final data = {
      "mobileNo": mobileNo,
      "fullName": name,
      "displayName": userName,
      "birthDate": birthDate,
      "profilePictureBase64": base64String ?? "NA",
      "imageType": fileType ?? "string",
      "stateName": state,
      "location": city,
    };

    final url = Uri.parse(completeProfileAPI);
    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(data),
    );
    return response;
  }

  Future<http.Response> getMemberDetails({required String memberId}) async {
    final headers = {'accept': '*/*'};
    final url = Uri.parse('$getMemberDetailsAPI$memberId');
    final response = await http.get(url, headers: headers);
    return response;
  }

  Future<http.Response> sendFCMToken({
    required num userId,
    required String fcmToken,
  }) async {
    final headers = {'accept': '*/*', 'Content-Type': 'application/json'};
    final data = {"memberId": userId, "token": fcmToken};

    final url = Uri.parse(sendFCMTokenAPI);
    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(data),
    );
    return response;
  }
}
