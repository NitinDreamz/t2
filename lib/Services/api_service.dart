import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/constants.dart';
import '../constants/session_manager.dart'; // Assuming your API URLs are here

class ApiService {
  static Future<http.Response> addCall({
    required int callerId,
    required int calleeId,
  }) async {
    final headers = {'accept': '*/*', 'Content-Type': 'application/json'};
    final data = {"callerId": callerId, "receiverId": calleeId};
    final url = Uri.parse(addCallAPI);
    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(data),
    );
    return response;
  }

  static Future<http.Response> endCall({
    required int memberId,
    required int callId,
    bool autoCancel = false,
  }) async {
    final headers = {
      'accept': 'text/plain',
      'content-type': 'application/x-www-form-urlencoded',
    };

    final data = '';
    final url = Uri.parse('$endCallAPI/$callId/$memberId/$autoCancel');
    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(data),
    );
    return response;
  }

  /// THis is for updating start time on server
  static Future<http.Response> acceptCall({required String callId}) async {
    final headers = {
      'accept': 'text/plain',
      'content-type': 'application/x-www-form-urlencoded',
    };
    final data = '';
    final url = Uri.parse('$acceptCallAPI/$callId');
    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(data),
    );
    return response;
  }

  static Future<bool> verifyPaymentSignature({
    required String orderId,
    required String paymentId,
    required String signature,
  }) async {
    try {
      final headers = {'accept': '*/*', 'Content-Type': 'application/json'};
      final response = await http.post(
        Uri.parse(verifyPaymentAPI),
        body: jsonEncode({
          'razorpay_order_id': orderId,
          'razorpay_payment_id': paymentId,
          'razorpay_signature': signature,
          'memberId': SessionManager().memberId.toString(),
        }),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        return responseBody['success'] == true;
      } else {
        return false;
      }
    } catch (e) {
      print("Error verifying signature: $e");
      return false;
    }
  }
}
