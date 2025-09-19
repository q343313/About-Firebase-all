


import 'package:allaboutfirebase/allpaths.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'defaultevent.dart';
part 'defaulttates.dart';


class DefaultBloc extends Bloc<DefaultEvent,DefaultStates>{
  final FirebaseAuthentications firebaseAuthentications;
  DefaultBloc(this.firebaseAuthentications):super(DefaultStates()){
    on<ShowHidePassword>(_showhidepassword);
    on<LogoutUserAccount>(_logoutuseraccount);
  }

  _showhidepassword(ShowHidePassword event,Emitter<DefaultStates>emit){
    emit(state.copyWith(showpassword: !state.showpassword));
  }

  _logoutuseraccount(LogoutUserAccount event,Emitter<DefaultStates>emit)async{

    try {
      await firebaseAuthentications.logoutuser();

      var pref = await SharedPreferences.getInstance();
      pref.remove("email");
      pref.remove("password");

      emit(state.copyWith(message: "User Logout Succesfully"));

    }on FirebaseAuthException catch(e){
      emit(state.copyWith(message: e.code.toString()));
    }

  }
}