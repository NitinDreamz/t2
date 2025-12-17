// services/payment_service.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:traders_talk/Services/api_service.dart';
import 'package:traders_talk/network/connection_manager.dart';
import 'package:traders_talk/util/ui_helper.dart';
import '../../constants/constants.dart';
import '../../constants/session_manager.dart';

class PaymentService {
  // --- Singleton Pattern ---
  static final PaymentService _instance = PaymentService._internal();

  Function(String paymentId)? _onPaymentSuccess;
  Function(String errorMessage)? _onPaymentError;

  factory PaymentService() {
    return _instance;
  }

  late final Razorpay _razorpay;

  // Use StreamControllers for more flexible UI updates
  // Or simply pass callbacks directly to the initiateRecharge method.
  // For this example, we'll keep it simple and use callbacks passed in the method.

  PaymentService._internal() {
    _razorpay = Razorpay();
    // Handlers are set up once
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  /// Initiates the recharge process.
  Future<void> initiateRecharge({
    required double amount,
    required int minutes,
    required BuildContext context,
    required Function(String paymentId) onPaymentSuccess,
    required Function(String errorMessage) onPaymentError,
  }) async {
    // Step 1: Call your server to create a Razorpay order.
    // This is a critical security step. Never create orders on the client.

    _onPaymentSuccess = onPaymentSuccess;
    _onPaymentError = onPaymentError;

    try {
      final orderData = await _createOrderOnServer(amount, minutes, context);
      if (orderData == null) {
        onPaymentError("Failed to create a payment order. Please try again.");
        return;
      }
      // Get user details for pre-filling payment sheet
      final user =
          SessionManager().user; // Make sure SessionManager is initialized

      // Step 2: Prepare the options for Razorpay checkout.
      var options = {
        'key': orderData['razorpayKeyId'],
        // Use the key from your server
        'amount': orderData['amount'],
        // Amount in the smallest currency unit (paise)
        'order_id': orderData['orderId'],
        'name': 'Traders Talk Recharge',
        'description': 'Add funds to your wallet',
        'prefill': {
          'contact': user?.mobileNo ?? '', // Use user's phone number
          'email': '',
        },
        'method': {'upi': true},
      };
      // Step 3: Open the Razorpay checkout.
      _razorpay.open(options);
    } catch (e) {
      debugPrint("Error opening Razorpay checkout: $e");
      onPaymentError("An unexpected error occurred. Please try again.");
    }
  }

  /// Calls your backend to securely create a Razorpay order.
  Future<Map<String, dynamic>?> _createOrderOnServer(
    double amount,
    int minutes,
    BuildContext context,
  ) async {
    try {
      if (!await ConnectionManager.isConnected()) {
        UiHelper.showSnackBar("No Internet Connection");
      }
      final user = SessionManager().user;
      if (user == null) return null;

      final headers = {'accept': '*/*', 'Content-Type': 'application/json'};
      final data = {
        "memberId": user.memberId.toString(),
        "amount": amount,
        "minutes": minutes.toString(),
      };
      final url = Uri.parse(createRazorpayOrderAPI);
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        debugPrint("Server error creating order: ${response.body}");
        return null;
      }
    } catch (e) {
      debugPrint("Network error creating order: $e");
      return null;
    }
  }

  // --- Razorpay Event Handlers ---

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    bool status = await ApiService.verifyPaymentSignature(
      orderId: response.data!['razorpay_order_id'],
      paymentId: response.data!['razorpay_payment_id'],
      signature: response.data!['razorpay_signature'],
    );
    if (status) {
      _onPaymentSuccess?.call(response.paymentId ?? '');
      debugPrint("✅ Payment Successful: ${response.paymentId}");
    } else {
      _onPaymentError?.call("Payment verification failed");
      debugPrint("❌ Payment Failed: ${response.paymentId}");
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    _onPaymentError?.call("Payment verification failed");
    UiHelper.getRechargeHistoryList();
    debugPrint(
      "❌ Client-side Payment Failed: ${response.code} - ${response.message}",
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    // This is triggered when the user is redirected to a UPI app.
    debugPrint("📦 Redirecting to External Wallet: ${response.walletName}");
  }

  void dispose() {
    _razorpay.clear();
  }
}
