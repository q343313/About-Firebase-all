


import 'package:allaboutfirebase/allpaths.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/enums.dart';

part 'loginevent.dart';
part 'loginstates.dart';


class LoginBloc extends Bloc<LoginEvent,LoginUserStates>{
  final FirebaseAuthentications firebaseAuthentications;
  LoginBloc(this.firebaseAuthentications):super(LoginUserStates()){
    on<AddLoginEmail>(_adduseremail);
    on<AddLoginPassword>(_adduserpassword);
    on<LoginUserAccount>(_loginuseraccount);
    on<ResetLoginStates>(_resetuserstates);
  }

  _adduseremail(AddLoginEmail event,Emitter<LoginUserStates>emit){
    emit(state.copyWith(email: event.email));
  }

  _adduserpassword(AddLoginPassword event,Emitter<LoginUserStates>emit){
    emit(state.copyWith(password: event.password));
  }

  _resetuserstates(ResetLoginStates event,Emitter<LoginUserStates>emit){
    emit(state.copyWith(email: "",password: "",loginStates: LoginStates.initial));
  }

  _loginuseraccount(LoginUserAccount event,Emitter<LoginUserStates>emit)async{
    emit(state.copyWith(loginStates: LoginStates.loading));

    try {

      await firebaseAuthentications.loginuser(state.email, state.password);
      var pref = await SharedPreferences.getInstance();
      pref.setString("email", state.email);
      pref.setString("password", state.password);
      emit(state.copyWith(loginStates: LoginStates.success,message: "User Login Succesfully"));

    }on FirebaseAuthException catch(e){
      if(e.code == "user-not-found"){
        emit(state.copyWith(loginStates: LoginStates.notexists,message: e.code.toString()));
      }else {
        emit(state.copyWith(loginStates: LoginStates.failure,message: e.message.toString()));
      }
    }

  }

}