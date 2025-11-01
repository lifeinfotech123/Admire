import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:olx_india/provider/api_provider.dart';
import 'package:olx_india/provider/category_provider/category_provider.dart';
import 'package:olx_india/provider/splash_screen_provider.dart';
import 'package:olx_india/provider/statemanagement_provider.dart';
import 'package:olx_india/resources/Theme/appTheme.dart';
import 'package:olx_india/resources/Theme/theme_changer_provider.dart';
import 'package:olx_india/view/authentication/authenticcation_provider/authentication_provider.dart';
import 'package:olx_india/view/plan/plan_playment_provider.dart';
import 'package:olx_india/view/splash_screen/splash_screen.dart';
import 'package:provider/provider.dart';
import 'package:get/get.dart';
import 'firebase_options.dart';
import 'internet/connectivity_services.dart';
import 'internet/no_internect_connection_page.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  HttpOverrides.global = MyHttpOverrides();
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,);
  FirebaseMessaging.onBackgroundMessage(_firbaseMessagingHandler);
  Get.put(NetworkService(), permanent: true);
  runApp(const MyApp());
}


@pragma('vm:entry-pont')
Future<void>_firbaseMessagingHandler(RemoteMessage message)async{
  await Firebase.initializeApp();
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SplashScreenProvider()),
        ChangeNotifierProvider(create: (context) => StateManagementProvider()),
        ChangeNotifierProvider(create: (context) => ThemeChangerProvider()),
        ChangeNotifierProvider(create: (context) => AuthenticationProvider()),
        ChangeNotifierProvider(create: (context) => CategoryProvider()),
        ChangeNotifierProvider(create: (context) => ApiProvider()),
        ChangeNotifierProvider(create: (context) => PlanPaymentProvider()),
      ],

      builder: (context, child) {
        final themeProvider = Provider.of<ThemeChangerProvider>(context);
        return GetMaterialApp(
          themeMode: themeProvider.themeMode,
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          debugShowCheckedModeBanner: false,
          home: Obx(() {
            return Get.find<NetworkService>().isConnected.value
                ? SplashScreen()
                : NoInternetScreen();
          }),
        );
      },
    );
  }
}
