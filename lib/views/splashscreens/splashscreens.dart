


import 'package:allaboutfirebase/data/notification_data/notificatication_services.dart';
import 'package:allaboutfirebase/repository/splashservices/splashservices.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Splashscreens extends StatefulWidget{
  const Splashscreens({super.key});

  @override
  State<Splashscreens> createState() => _SplashscreensState();
}

class _SplashscreensState extends State<Splashscreens> {


  NotificationServices notificationServices = NotificationServices();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SplashServices().islogin(context);
    notificationServices.requestNotificationPermission();
    notificationServices.isTokenResfreash();
    notificationServices.init(context);
    notificationServices.firebaseinit(context);

   notificationServices.getDeviceToken().then((value){
     print("This is Firebase Device Token : $value");
   });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF3F51B5),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(image: AssetImage("assets/images/newlogo.png"),width: 300,height: 300,),
            SizedBox(height: 20,),
            Text("All About Firebase",style: TextStyle(fontFamily: "bold",fontSize: 29,color: Colors.white),)
          ],
        ),
      ),
    );
  }
}
