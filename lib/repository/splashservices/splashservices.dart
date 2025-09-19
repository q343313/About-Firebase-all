


import 'package:allaboutfirebase/config/route/routenames.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';

class SplashServices{

  islogin(BuildContext context)async{

    await Future.delayed(Duration(seconds: 3),(){
      final user = FirebaseAuth.instance.currentUser;
      if (user == null){
        Navigator.pushReplacementNamed(context, RoutesNames.signupscreen);
      }else{
        Navigator.pushReplacementNamed(context, RoutesNames.homescreen);
      }
    });
  }

}