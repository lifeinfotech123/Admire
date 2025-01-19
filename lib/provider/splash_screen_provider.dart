import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../view/welcome_screen/welome_screen.dart';

import 'package:flutter/material.dart';

class SplashScreenProvider with ChangeNotifier {
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  Future<void> initializeApp(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 5));
    _isLoading = false;
    notifyListeners();

    // Navigate to your home screen or next screen
    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => WelcomeScreen(), // Replace WelcomeScreen with your actual screen
        ),
      );
    }
  }
}
