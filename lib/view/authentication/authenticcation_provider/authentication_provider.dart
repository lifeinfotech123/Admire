import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart'as http;
import 'package:olx_india/Utils/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../dashboard/bottom_navigation_bar.dart';


class AuthenticationProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final Map<String, String> headers = {
    'Authorization': 'LIFE9090#',
    'Content-Type': 'application/json',
  };

  Future<String?> _getBaseUrl() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('base_url');
  }
  Future<void> login(String email, String password, String fcm_token, BuildContext context) async {
    _isLoading = true;
    notifyListeners();

    String? baseUrl = await _getBaseUrl();

    final url = '$baseUrl/api/login';

    try {
      var res = await http.post(
        Uri.parse(url),
        headers: headers,
        body: json.encode({
          'email': email,
          'password': password,
          'fcm_token': fcm_token,
        }),
      );

      _isLoading = false;
      notifyListeners();

      var data = json.decode(res.body);

      if (res.statusCode == 200) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setBool('is_logged_in', true);
        await prefs.setInt('user_id', data['user_id']); // Save user_id in SharedPreferences

        Utils.showSuccessSnackBar(context: context, message: 'Login Successfully');
        print(res.body);
        Get.offAll(AppBottomNavigationBar()); // Navigate to Dashboard
      } else {
        print(res.body);
        // Extract detailed error message
        String errorMessage = data['message']?.toString() ??
            data['error']?.toString() ??
            "Login failed. Please try again.";
        Utils.showErrorSnackBar(context: context, message: errorMessage);
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      Utils.showErrorSnackBar(context: context, message: "An error occurred. Please try again.");
    }
  }

  Future<void> signup(
      String name,
      String email,
      String mobile,
      String password,
      String stateId,
      String cityId,
      String fcm_token,
      BuildContext context
      ) async {
    _isLoading = true;
    notifyListeners();

    String? baseUrl = await _getBaseUrl();
    if (baseUrl == null) {
      _isLoading = false;
      notifyListeners();
      Utils.showErrorSnackBar(context: context, message: "Base URL not found");
      return;
    }

    final url = '$baseUrl/api/user-register';

    var body = json.encode({
      'name': name,
      'email': email,
      'mobile_number': mobile,
      'password': password,
      'state_id': stateId,
      'city_id': cityId,
      'fcm_token': fcm_token,
    });

    print("fcmbody $body");

    try {
      var res = await http.post(
        Uri.parse(url),
        headers: headers,
        body: body,
      );

      _isLoading = false;
      notifyListeners();

      var responseData = json.decode(res.body);

      if (res.statusCode == 200) {
        int userId = responseData['data']['id'];
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setInt('user_id', userId);
        print(res.body.toString());

        Utils.showSuccessSnackBar(context: context, message: "Signup successful!");
        Get.off(AppBottomNavigationBar());
      } else {
        print(res.body.toString());

        String errorMessage = responseData['message']?.toString() ??
            responseData['error']?.toString() ??
            "Signup failed, please try again.";

        // Handle validation errors
        if (responseData['errors'] != null && responseData['errors'] is Map) {
          final errors = responseData['errors'] as Map<String, dynamic>;
          final detailedMessages = errors.entries
              .map((entry) => "${entry.key}: ${entry.value.join(', ')}")
              .join('\n');
          errorMessage += '\n$detailedMessages';
        }

        Utils.showErrorSnackBar(context: context, message: errorMessage);
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Network error: $e"),
          backgroundColor: Colors.red,
          action: SnackBarAction(
            label: 'Retry',
            textColor: Colors.white,
            onPressed: () {
              signup(name, email, mobile, password, stateId, cityId, fcm_token, context);
            },
          ),
        ),
      );
    }
  }


}
