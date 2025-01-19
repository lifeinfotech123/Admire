import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:olx_india/provider/splash_screen_provider.dart';
import 'package:olx_india/provider/statemanagement_provider.dart';
import 'package:olx_india/view/splash_screen/splash_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [

      ChangeNotifierProvider(create: (context) => SplashScreenProvider()),
      ChangeNotifierProvider(create: (context) => StateManagementProvider()),
    ],
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,

        home: SplashScreen(),
      ),
    );
  }
}


