
import 'package:allaboutfirebase/allpaths.dart';
import 'package:flutter/material.dart';

class Signuptextfieldemail extends StatelessWidget {
   Signuptextfieldemail({super.key});

  final AppControllers appControllers = AppControllers();

  @override
  Widget build(BuildContext context) {
    return CustomTextfieldWidget(
      controller: appControllers.emailcontroller,
      label: "Email",
      onChanged: (value)=>context.read<SignupBloc>().add(Changeemail(email: value)),
      validator: (value)=>AppVallidations.emailvallidation(value.toString()),
      preffix: Icon(Icons.email),
    );
  }
}


class CustomTextfieldpassword extends StatelessWidget {
   CustomTextfieldpassword({super.key});

  final AppControllers appControllers = AppControllers();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DefaultBloc, DefaultStates>(
      builder: (context, state) {
        return CustomTextfieldWidget(
          controller:appControllers.passwordcontroller,
          onChanged: (value)=>context.read<SignupBloc>().add(ChangePassword(password: value)),
          obstracteext: state.showpassword,
          suffixicon: IconButton(onPressed: (){
            context.read<DefaultBloc>().add(ShowHidePassword());
          }, icon: Icon(state.showpassword?Icons.visibility:Icons.visibility_off)),
          label: "Password",
          validator: (value)=>AppVallidations.passwordvallidation(value.toString()),
          preffix: Icon(Icons.password),
        );
      },
    );
  }
}

