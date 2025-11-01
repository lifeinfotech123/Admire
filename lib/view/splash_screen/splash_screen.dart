import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:olx_india/resources/ImageAssets/ImageAssets.dart';
import 'package:provider/provider.dart';

import '../../provider/splash_screen_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import '../../providers/splash_screen_provider.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final splashProvider = Provider.of<SplashScreenProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      splashProvider.initializeApp(context);
    });

    return Scaffold(
      body: Consumer<SplashScreenProvider>(
        builder: (context, splashProvider, child) {
          return Center(
            child: splashProvider.isLoading
                ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  ImageAssets.banner,
                  width: 200,
                  height: 200,
                ),
                const SizedBox(height: 20),
                const CircularProgressIndicator(
                  color: Color(0xFF0097A7),
                  strokeWidth: 3.0,
                ), // Show loading indicator
              ],
            )
                : const SizedBox(), // Empty when navigation happens
          );
        },
      ),
    );
  }
}
