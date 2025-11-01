import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import '../view/splash_screen/splash_screen.dart';
import 'no_internect_connection_page.dart';
class NetworkService extends GetxController {
  final Connectivity _connectivity = Connectivity();
  final RxBool isConnected = true.obs; // Observable for real-time UI updates

  @override
  void onInit() {
    super.onInit();
    _checkInitialConnection();
    _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) {
      bool connectionStatus = results.any((result) => result != ConnectivityResult.none);
      isConnected.value = connectionStatus;
      _handleNavigation(connectionStatus);
    });
  }

  Future<void> _checkInitialConnection() async {
    List<ConnectivityResult> results = await _connectivity.checkConnectivity();
    bool initialStatus = results.any((result) => result != ConnectivityResult.none);
    isConnected.value = initialStatus;
  }

  void _handleNavigation(bool hasInternet) {
    if (!hasInternet) {
      Get.offAll(() => const NoInternetScreen(), transition: Transition.fade);
    } else {
      Get.offAll(() =>  SplashScreen(), transition: Transition.fade);
    }
  }
}
