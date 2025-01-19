import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/splash_screen_provider.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final splashScreenProvider = Provider.of<SplashScreenProvider>(context, listen: false);

    // Trigger the initialization after the first build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      splashScreenProvider.initializeApp(context);
    });

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          // image: DecorationImage(
          //   image: NetworkImage('https://thumbs.dreamstime.com/b/olx-letter-technology-logo-design-white-background-creative-initials-concept-252399574.jpg'), // Set the background image
          //   fit: BoxFit.cover, // Cover the entire screen
          // ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                'https://thumbs.dreamstime.com/b/olx-letter-technology-logo-design-white-background-creative-initials-concept-252399574.jpg', // Logo or additional content
                width: 200,
                height: 200,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

