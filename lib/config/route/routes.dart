


import 'package:allaboutfirebase/config/route/routenames.dart';
import 'package:allaboutfirebase/views/authscreens/forgetpassword/forgetpasswordscreens.dart';
import 'package:allaboutfirebase/views/authscreens/loginscreens/loginscreens.dart';
import 'package:allaboutfirebase/views/authscreens/profilescreens.dart';
import 'package:allaboutfirebase/views/authscreens/signupscreens/signupscreens.dart';
import 'package:allaboutfirebase/views/splashscreens/splashscreens.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../views/navigationsbarscreens/navigationbasescreens.dart';

class Routes{
  static Route<dynamic>generateroute(RouteSettings setting){
    switch(setting.name){
      case RoutesNames.splashscreen:
        return MaterialPageRoute(builder: (_)=>Splashscreens());
      case RoutesNames.signupscreen:
        return MaterialPageRoute(builder: (_)=>Sgnupscreens());
      case RoutesNames.loginscreen:
        return MaterialPageRoute(builder: (_)=>Loginscreens());
      case RoutesNames.forgetpassword:
        return MaterialPageRoute(builder: (_)=>Forgetpasswordscreens());
      case RoutesNames.homescreen:
        return MaterialPageRoute(builder: (_)=>Navigationbasescreens());
      case RoutesNames.profilescreen:
        return MaterialPageRoute(builder: (_)=>Profilescreens());
      default:
        return MaterialPageRoute(builder: (_){
          return Scaffold(
           body: Center(
             child: Column(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 Text("No Routes Found")
               ],
             ),
           ),
          );
        });
    }
  }
}