



import 'package:allaboutfirebase/bloc/loginbloc/loginbloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../bloc/signupbloc/signupbloc.dart';
import '../../utils/enums.dart';
import '../route/routenames.dart';
import 'customsnackbarwidgets.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';

class SignupActionButtons extends StatelessWidget {
  const SignupActionButtons({
    super.key,
    required this.controller,
    required this.formkey,
    required this.passwordcontroller,
    required this.emailcontroller
  });

  final AnimationController controller;
  final GlobalKey<FormState>formkey;
  final TextEditingController emailcontroller;
  final TextEditingController passwordcontroller;

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignupBloc,SignupStates>(listener: (context,state){
      if(state.authStates == AuthStates.profile) {
        context.read<SignupBloc>().add(ResetSignupStates());
        Navigator.pushReplacementNamed(context, RoutesNames.profilescreen);
        emailcontroller.clear();
        passwordcontroller.clear();
        CustomSnackbarWisget.awesoemsnckbarwidget(
            context: context,
            title: "Signup Successfull",
            message: state.message,
            contentType: ContentType.success);
      }
      else if(state.authStates == AuthStates.exists){
        context.read<SignupBloc>().add(ResetSignupStates());
        Navigator.pushReplacementNamed(context, RoutesNames.loginscreen);
        emailcontroller.clear();
        passwordcontroller.clear();
        CustomSnackbarWisget.flusbarwidget(context: context, title: "Already Exist", message: state.message);
      }
      else if(state.authStates == AuthStates.failure){
        context.read<SignupBloc>().add(ResetSignupStates());
        print(state.message);
        emailcontroller.clear();
        passwordcontroller.clear();
        CustomSnackbarWisget.flusbarwidget(context: context, title: "Signup Failer", message: state.message,color: Colors.red);
      }
    },
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(onPressed: (){
          final buttons = context.read<SignupBloc>().state;
          if(formkey.currentState!.validate()){
            if(buttons.checkbox == false){
              CustomSnackbarWisget.awesoemsnckbarwidget(
                  context: context,
                  title: "Enable", message: "Enable checkbox first", contentType: ContentType.warning);
            }else {
              context.read<SignupBloc>().add(CreateUserAccount());
            }
          }
        },
            child: BlocBuilder<SignupBloc,SignupStates>(builder: (context,state){
              switch(state.authStates){
                case AuthStates.loading:
                  return SpinKitFadingCircle(
                    controller: controller,
                    color: Colors.white,
                  );
                case AuthStates.failure:
                case AuthStates.exists:
                case AuthStates.notexists:
                case AuthStates.initial:
                case AuthStates.profile:
                case AuthStates.succes:
                  return Text("Signup",style: TextStyle(color: Colors.white,fontFamily: "bold",fontSize: 23),);
              }
            })),
      ),);
  }
}

class LoginActionButtons extends StatelessWidget {
  const LoginActionButtons({
    super.key,
    required this.controller,
    required this.formkey,
    required this.passwordcontroller,
    required this.emailcontroller
  });

  final AnimationController controller;
  final GlobalKey<FormState>formkey;
  final TextEditingController emailcontroller;
  final TextEditingController passwordcontroller;

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc,LoginUserStates>(listener: (context,state){
      if(state.loginStates == LoginStates.success) {
        context.read<LoginBloc>().add((ResetLoginStates()));
        Navigator.pushReplacementNamed(context, RoutesNames.homescreen);
        emailcontroller.clear();
        passwordcontroller.clear();
        CustomSnackbarWisget.awesoemsnckbarwidget(
            context: context,
            title: "Login Successfull",
            message: state.message,
            contentType: ContentType.success);
      }
      else if(state.loginStates == LoginStates.notexists){
        context.read<LoginBloc>().add((ResetLoginStates()));
        Navigator.pushReplacementNamed(context, RoutesNames.signupscreen);
        emailcontroller.clear();
        passwordcontroller.clear();
        CustomSnackbarWisget.flusbarwidget(context: context, title: "Not Exist", message: state.message);
      }
      else if(state.loginStates == LoginStates.failure){
        context.read<LoginBloc>().add((ResetLoginStates()));
        print(state.message);
        emailcontroller.clear();
        passwordcontroller.clear();
        CustomSnackbarWisget.flusbarwidget(context: context, title: "Login Failer", message: state.message,color: Colors.red);
      }
    },
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(onPressed: (){
          if(formkey.currentState!.validate()){
              context.read<LoginBloc>().add(LoginUserAccount());
          }
        },
            child: BlocBuilder<LoginBloc,LoginUserStates>(builder: (context,state){
              switch(state.loginStates){
                case LoginStates.loading:
                  return SpinKitFadingCircle(
                    controller: controller,
                    color: Colors.white,
                  );
                case LoginStates.failure:
                case LoginStates.notexists:
                case LoginStates.initial:
                case LoginStates.success:
                  return Text("Login",style: TextStyle(color: Colors.white,fontFamily: "bold",fontSize: 23),);
              }
            })),
      ));
  }
}