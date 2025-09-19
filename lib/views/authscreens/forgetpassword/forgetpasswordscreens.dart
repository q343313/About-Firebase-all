import 'package:allaboutfirebase/allpaths.dart';
import 'package:allaboutfirebase/bloc/forgetpasswordbloc/forgetpasswordbloc.dart';
import 'package:allaboutfirebase/main.dart';
import 'package:allaboutfirebase/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../../../config/components/customdesighncontaner.dart';

class Forgetpasswordscreens extends StatefulWidget {
  const Forgetpasswordscreens({super.key});

  @override
  State<Forgetpasswordscreens> createState() => _ForgetpasswordscreensState();
}

class _ForgetpasswordscreensState extends State<Forgetpasswordscreens> {
  final AppControllers appControllers = AppControllers();
  late ForgetPasswordBloc forgetPasswordBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    forgetPasswordBloc = ForgetPasswordBloc(getIt());
  }

  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => forgetPasswordBloc,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                DesighContainer(title: "Forget Password"),
                SizedBox(height: 60,),
                Form(
                  key: _formkey,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28.0),
                    child: Column(
                      children: [
                        BlocBuilder<ForgetPasswordBloc, ForgetPasswordStates>(
                          builder: (context, state) {
                            return CustomTextfieldWidget(
                              onChanged: (value)=>context.read<ForgetPasswordBloc>().add(AddForgetEmail(email: value)),
                                validator: (value)=>AppVallidations.emailvallidation(value.toString()),
                                preffix: Icon(Icons.account_circle_rounded),
                                controller: appControllers.emailcontroller
                                , label: "Email");
                          },
                        ),
                        SizedBox(height: 120,),
                        ForgetPasswordActionButton(formkey:_formkey ,),
                        SizedBox(height: 80,),
                        ReusableRowImages(callback: () {
                          Navigator.pushReplacementNamed(
                              context, RoutesNames.signupscreen);
                        }, text: "Don't have Account", buttonname: "Signup",)
                      ],
                    ),
                  ),
                )
          
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class ForgetPasswordActionButton extends StatelessWidget {
   ForgetPasswordActionButton({super.key,required this.formkey});

  final GlobalKey<FormState>formkey;
  final AppControllers appControllers = AppControllers();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgetPasswordBloc,ForgetPasswordStates>(listener: (context,state){
      if(state.forgetPasswordEnum == ForgetPasswordEnum.success){
        context.read<ForgetPasswordBloc>().add(ResetForgetPaswordStates());
        CustomSnackbarWisget.flusbarwidget(context: context, title: "Succesfully", message:state.message);
        appControllers.emailcontroller.clear();

      }else if (state.forgetPasswordEnum == ForgetPasswordEnum.failure){
        context.read<ForgetPasswordBloc>().add(ResetForgetPaswordStates());
        CustomSnackbarWisget.flusbarwidget(context: context, title: "Failure", message:state.message);
        appControllers.emailcontroller.clear();
      }
    },
    child: BlocBuilder<ForgetPasswordBloc,ForgetPasswordStates>(builder: (context,state){
      return SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(onPressed: (){
          if(formkey.currentState!.validate()){
            context.read<ForgetPasswordBloc>().add(SendForgetPasswrod());
          }
        },
            child: BlocBuilder<ForgetPasswordBloc,ForgetPasswordStates>(builder: (context,state){
              switch(state.forgetPasswordEnum){
                case ForgetPasswordEnum.loading:
                  return CircularProgressIndicator(color: Colors.blue,);
                case ForgetPasswordEnum.success:
                case ForgetPasswordEnum.failure:
                case ForgetPasswordEnum.initial:
                  return Text("Send Email",style: TextStyle(color: Colors.white,fontFamily: "bold",fontSize: 23),);
              }
            })),
      );
    }),);
  }
}
