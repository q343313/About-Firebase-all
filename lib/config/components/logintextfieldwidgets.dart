import 'package:allaboutfirebase/allpaths.dart';
import 'package:allaboutfirebase/bloc/loginbloc/loginbloc.dart';
import 'package:flutter/material.dart';

class LoginEmailTextfieldwidget extends StatelessWidget {
  LoginEmailTextfieldwidget({super.key});

  final AppControllers appControllers = AppControllers();

  @override
  Widget build(BuildContext context) {
    return CustomTextfieldWidget(
          controller: appControllers.loginemailcontroller,
          label: "Email",
          onChanged: (value) =>
              context.read<LoginBloc>().add(AddLoginEmail(email: value)),
          validator: (value) =>
              AppVallidations.emailvallidation(value.toString()),
          preffix: Icon(Icons.email),
        );
  }
}


class LoginPasswordTextfieldwidget extends StatelessWidget {
  LoginPasswordTextfieldwidget({super.key});

  final AppControllers appControllers = AppControllers();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DefaultBloc, DefaultStates>(
      builder: (context, states) {
        return CustomTextfieldWidget(
              obstracteext: states.showpassword,
              suffixicon: IconButton(onPressed: (){context.read<DefaultBloc>().add(ShowHidePassword());
                }, icon: Icon(states.showpassword?Icons.visibility:Icons.visibility_off)),
              controller: appControllers.loginpasswordcontroller,
              label: "Password",
              onChanged: (value) =>
                  context.read<LoginBloc>().add(
                      AddLoginPassword(password: value)),
              validator: (value) =>
                  AppVallidations.passwordvallidation(value.toString()),
              preffix: Icon(Icons.password),
            );
          },
        );
  }
}
