

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:olx_india/main.dart';
import 'package:olx_india/view/dashboard/bottom_navigation_bar.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';


import '../../Utils/utils.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';


class PlanPaymentProvider with ChangeNotifier {
  late Razorpay _razorpay;
  bool _isProcessing = false;
  String? _currentPlanId;

  final Map<String, String> headers = {
    'Authorization': 'LIFE9090#',
  };

  PlanPaymentProvider() {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  bool get isProcessing => _isProcessing;

  void openCheckout(double amount, String planId) {
    _currentPlanId = planId;

    var options = {
      'key': 'rzp_test_mjS8PsNIOPxysy',
      'amount': (amount * 100).toInt(),
      'name': 'Your App Name',
      'description': 'Plan Payment',
      'prefill': {
        'contact': '1234567890',
        'email': 'test@example.com',
      },
      'external': {
        'wallets': ['paytm']
      }
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error opening Razorpay: $e');
    }
  }

  // ✅ FIXED: Removed BuildContext from function parameters
  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    debugPrint('Payment Success: ${response.paymentId}');

    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? userId = prefs.getInt('user_id');

    if (userId != null && response.paymentId != null) {
      await _sendPaymentIdToServer(userId.toString(), response.paymentId!);

      if (_currentPlanId != null) {
        await upgradePlan(_currentPlanId!);
      }
    } else {
      debugPrint("User ID not found in SharedPreferences");
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    debugPrint('Payment Error: ${response.code} - ${response.message}');
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    debugPrint('External Wallet: ${response.walletName}');
  }

  Future<void> _sendPaymentIdToServer(String userId, String paymentId) async {
    const String url = "https://admire.net.in/api/add-payment-id";

    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          "user_id": userId,
          "payment_id": paymentId,
        },
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        debugPrint("Payment ID Sent: ${data["message"]}");
      } else {
        debugPrint("Failed to send payment ID. Status Code: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error sending payment ID: $e");
    }
  }

  Future<void> upgradePlan(String planId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? userId = prefs.getInt('user_id');

    if (userId == null) {
      debugPrint("User ID not found in SharedPreferences");
      return;
    }

    const String url = "https://admire.net.in/api/upgrade-plan";

    _isProcessing = true;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          "user_id": userId.toString(),
          "plan_id": planId,
        },
        headers: headers,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);
        debugPrint("Plan Upgrade Response: ${data["message"]}");
        // _showSuccessDialog();
      } else {
        debugPrint("Failed to upgrade plan. Status Code: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error upgrading plan: $e");
    }
    _isProcessing = false;
    notifyListeners();
  }

  void _showSuccessDialog() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: navigatorKey.currentContext!,
        builder: (context) => AlertDialog(
          title: const Text("Success"),
          content: const Text("Plan upgraded successfully!"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );
    });
  }
  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }
}
