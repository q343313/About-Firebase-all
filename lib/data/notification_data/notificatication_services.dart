


import 'dart:convert';
import 'dart:math';

import 'package:allaboutfirebase/main.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../views/navigationsbarscreens/messegingscreens.dart';

class NotificationServices {

  // Inside your NotificationServices class

  void init(BuildContext context) {
    const AndroidInitializationSettings androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings();
    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        print(response.payload);
        if (response.payload != null && response.payload!.isNotEmpty) {
          final Map<String, dynamic> payloadMap = jsonDecode(response.payload!);
          print("The Payload is $payloadMap");
          handlemessage(payloadMap);
        }
      },
    );
  }

  FirebaseMessaging firebaseMessaging  = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  // ToDo Permission for firebase to get notifications
  void requestNotificationPermission()async{
    NotificationSettings notificationSettings = await firebaseMessaging.requestPermission(
      alert: true,
      announcement:true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      providesAppNotificationSettings: true,
      provisional: true,
      sound: true
    );
    if(notificationSettings.authorizationStatus == AuthorizationStatus.authorized){
      print("User Grandeed Provesional Permission");
    }else if(notificationSettings.authorizationStatus == AuthorizationStatus.provisional){
      print("User Geanted Provesional Permission");
    }else{
      print("User Dismiss Permissions");
    }
  }

  // ToDo Get our firebase messeging token
  Future<String>getDeviceToken()async{
   String? token = await firebaseMessaging.getToken();
   return token!;
  }

  // Todo Refreash our firebase token if it expired
  void isTokenResfreash()async{
    firebaseMessaging.onTokenRefresh.listen((event){
      if (kDebugMode) {
        print("Refresh : $event");
      }
    });
  }

  // Todo Get firebase message and show it in ui
  void firebaseinit(BuildContext context) {
    FirebaseMessaging.onMessage.listen((message) {
      if (kDebugMode) {
        print(message.notification!.title.toString());
        print(message.notification!.body.toString());
        print("Payload : ${message.data.toString()}");
      }
      // We are in the foreground, so we show the notification.
      shownotifications(message);
    });
  }

// Todo Show notification in our app function
  Future<void> shownotifications(RemoteMessage message) async {
    AndroidNotificationChannel channel = const AndroidNotificationChannel(
        "my_channel_id",
        "My Channel Id",
        importance: Importance.max
    );

    AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
      channel.id.toString(),
      channel.name.toString(),
      channelDescription: "My First Channel",
      importance: Importance.high,
      priority: Priority.high,
      ticker: "ticker",
      icon: '@mipmap/ic_launcher',
    );

    const DarwinNotificationDetails darwinNotificationDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBanner: true,
      presentSound: true,
    );

    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: darwinNotificationDetails,
    );

    String payload = jsonEncode(message.data);

    // Using a random ID for the notification is a good practice to avoid overwriting.
    final int notificationId = Random().nextInt(1000);

    Future.delayed(Duration.zero, () {
      flutterLocalNotificationsPlugin.show(
        notificationId,
        message.notification!.title.toString(),
        message.notification!.body.toString(),
        notificationDetails,
        payload: payload,
      );
    });
  }

  void handlemessage(Map<String,dynamic> payload){
    if(payload["next"] == "message"){
      navigatorKey.currentState?.push(
       MaterialPageRoute(builder: (context) => Messegingscreens(id: payload["id"].toString(),)),
     );
    }
  }

  Future<void>setupInteractmessage()async{
    RemoteMessage? initialmessage = await firebaseMessaging.getInitialMessage();
    if(initialmessage != null){
      handlemessage(initialmessage.data);
    }
  }

}