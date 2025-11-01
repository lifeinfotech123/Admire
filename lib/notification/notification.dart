
import 'dart:math';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationServices{
  final FlutterLocalNotificationsPlugin flutterLocalNotificationPlugin = FlutterLocalNotificationsPlugin();
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  void requestNotificationPermission () async{
    NotificationSettings settings  =  await messaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true,
    );
    if(settings.authorizationStatus == AuthorizationStatus.authorized){
      print("user granded permissin ");
    }else if (settings.authorizationStatus == AuthorizationStatus.provisional){
      print("user granded provisional permissin ");
    }else{
      print('User denied permission::::::::::::');
    }
  }

  void initLocalNotification(BuildContext context,RemoteMessage message) async{
    // var androidInitlization =  AndroidInitializationSettings("@mipmap/ic_launcher");
    var androidInitlization =  AndroidInitializationSettings("@drawable/ic_notification");
    var iosInitlization =  DarwinInitializationSettings();

    var initializationSettings =  InitializationSettings(
      android: androidInitlization,
      iOS: iosInitlization,
    );
    await flutterLocalNotificationPlugin.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: (payload){

        }
    );
  }

  Future<String> getDeviceToken() async{
    String ? token =  await messaging.getToken();
    return token!;
  }


  Future<void> showNotification(RemoteMessage message)async {
    final AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    final InitializationSettings initializationSettings =
    InitializationSettings(android: initializationSettingsAndroid);

    await flutterLocalNotificationPlugin.initialize(initializationSettings);
    print('this notyfing messgae');
    AndroidNotificationChannel channel =  AndroidNotificationChannel(
      Random.secure().nextInt(1000).toString(),
      "High Importance Notification",
      importance: Importance.max,
    );
    AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
      channel.id.toString(),
      channel.name.toString(),
      channelDescription: "1",
      importance: Importance.high,
      priority: Priority.high,
      ticker: "ticker",
      // icon: "@drawable/ic_notification"
    );

    DarwinNotificationDetails darwinNotificationDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    NotificationDetails notificationDetails = NotificationDetails(
      android:  androidNotificationDetails,
      iOS:  darwinNotificationDetails,
    );

    Future.delayed(Duration.zero,(){
      flutterLocalNotificationPlugin.show(
          0,
          message.notification!.title.toString(),
          message.notification!.body.toString(),
          notificationDetails
      );

    });

  }

  void isTokeRefresh() async{
    messaging.onTokenRefresh.listen((event) {
      event.toString();
    });

  }

  void firebaseInit(){
    FirebaseMessaging.onMessage.listen((message) {
      print(message.notification!.title.toString());
      print(message.notification!.body.toString());
      showNotification(message);
    });
  }

}

