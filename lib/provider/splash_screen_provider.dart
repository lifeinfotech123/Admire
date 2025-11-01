import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../view/dashboard/bottom_navigation_bar.dart';
import '../view/welcome_screen/welome_screen.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';


class SplashScreenProvider with ChangeNotifier {
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  Future<void> initializeApp(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? isLoggedIn = prefs.getBool('is_logged_in') ?? false;

    bool success = await getWebsiteSettings();

    if (success) {
      await Future.delayed(const Duration(seconds: 2));

      _isLoading = false;
      notifyListeners();

      if (context.mounted) {
        if (isLoggedIn) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => AppBottomNavigationBar()), // Navigate to Dashboard
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => WelcomeScreen()), // Show Welcome/Login
          );
        }
      }
    } else {
      print("API request failed, staying on splash screen.");
    }
  }


  Future<bool> getWebsiteSettings() async {
    print("API is being called...");
    var url = 'https://admire.net.in/api/get-website-setting';

    try {
      var response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        String? websiteUrl = data['setting']?['website_url'];

        if (websiteUrl != null) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('base_url', websiteUrl);
          print('Base URL saved: $websiteUrl');
          return true;
        }
      }
      print('Error fetching website settings: ${response.body}');
    } catch (e) {
      print("Network error: $e");
    }
    return false;
  }


  Future<void> logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('is_logged_in');
    await prefs.remove('user_id');

    if (context.mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => WelcomeScreen()),
            (route) => false,
      );
    }
  }

}
