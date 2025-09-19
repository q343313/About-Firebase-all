
import 'package:allaboutfirebase/allpaths.dart';
import 'package:flutter/material.dart';
import '../../../config/components/customsignuptextfield.dart';

class Sgnupscreens extends StatefulWidget {
  const Sgnupscreens({super.key});

  @override
  State<Sgnupscreens> createState() => _SgnupscreensState();
}

class _SgnupscreensState extends State<Sgnupscreens> with TickerProviderStateMixin{
  late AnimationController controller;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = AnimationController(vsync: this,duration: Duration(seconds: 3))..repeat();
  }
  AppControllers appControllers = AppControllers();
  final formkey = GlobalKey<FormState>();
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
             DesighContainer(title: "Create Account"),
              SizedBox(height: 30.h,),
              Form(
                key: formkey,
                  child:
              Padding(padding: EdgeInsets.symmetric(horizontal: 28.w,vertical: 10),
              child: Column(
                children: [
                  Signuptextfieldemail(),
                  SizedBox(height: 10.h,),
                  CustomTextfieldpassword(),
                  CustomRowCheckboxWidget(),
                  SizedBox(height: 50.h,),
                  SignupActionButtons(
                    controller: controller,
                    formkey: formkey,
                    passwordcontroller: appControllers.passwordcontroller,
                    emailcontroller: appControllers.emailcontroller,
                  ),

                  SizedBox(height: 20.h,),
                  ReusableRowImages(callback: (){
                    Navigator.popAndPushNamed(context, RoutesNames.loginscreen);
                  },text: "Already have Account",buttonname: "Login",)
                ],
              ),)),

            ],
          ),
        ),
      ),
    );
  }
}
















