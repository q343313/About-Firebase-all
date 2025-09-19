



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/signupbloc/signupbloc.dart';

class CustomRowCheckboxWidget extends StatelessWidget {
  const CustomRowCheckboxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        context.read<SignupBloc>().add(OnCheckBoxButton());
      },
      child: BlocBuilder<SignupBloc, SignupStates>(
        buildWhen: (current,priveies)=>priveies.checkbox != current.checkbox,
        builder: (context, state) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Checkbox(value: state.checkbox, onChanged: (value){}),
              Text("Are you agree to accept all term condition and privcey\nof this app")
            ],
          );
        },
      ),
    );
  }
}