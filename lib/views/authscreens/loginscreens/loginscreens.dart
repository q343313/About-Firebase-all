
import 'package:allaboutfirebase/config/components/logintextfieldwidgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../../../allpaths.dart';

class Loginscreens extends StatefulWidget {
  const Loginscreens({super.key});
  @override
  State<Loginscreens> createState() => _LoginscreensState();
}

class _LoginscreensState extends State<Loginscreens>with TickerProviderStateMixin {
  late AnimationController controller;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = AnimationController(vsync: this,duration: Duration(seconds: 3))..repeat();
  }
  final AppControllers appControllers = AppControllers();
  final _formkey = GlobalKey<FormState>();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              DesighContainer(title: "Welcome Back"),
              SizedBox(height: 30.h,),
              Form(
                  key: _formkey,
                  child:
                  Padding(padding: EdgeInsets.symmetric(horizontal: 28.w,vertical: 10),
                    child: Column(
                      children: [
                        LoginEmailTextfieldwidget(),
                        SizedBox(height: 10.h,),
                        LoginPasswordTextfieldwidget(),
                        Align(alignment: Alignment.topRight,
                        child: TextButton(onPressed: (){
                          Navigator.pushNamed(context, RoutesNames.forgetpassword);
                        }, child: Text("Forget Password?",style: TextStyle(fontSize: 20,fontFamily: "semibold",color: Colors.blue),)),),
                        SizedBox(height: 50.h,),
                        LoginActionButtons(
                          controller: controller,
                          formkey: _formkey,
                          passwordcontroller: appControllers.loginpasswordcontroller,
                          emailcontroller: appControllers.loginemailcontroller,
                        ),

                        SizedBox(height: 20.h,),
                        ReusableRowImages(callback: (){
                          Navigator.pushReplacementNamed(context, RoutesNames.signupscreen);
                        },text: "Don't have Account",buttonname:"Signup" ,)
                      ],
                    ),)),

            ],
          ),
        ),
      ),
);
  }
}
