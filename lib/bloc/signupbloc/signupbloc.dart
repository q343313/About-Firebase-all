


import 'package:allaboutfirebase/data/authdata/firebaseauthentications.dart';
import 'package:allaboutfirebase/utils/enums.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'signupevent.dart';
part 'signupstates.dart';


class SignupBloc extends Bloc<SignupEvent,SignupStates>{
  final FirebaseAuthentications firebaseAuthentications;
  SignupBloc(this.firebaseAuthentications):super(SignupStates()){
    on<Changeemail>(_addemail);
    on<ChangeUserName>(_addusername);
    on<ChangePassword>(_addpassword);
    on<AddUserImage>(_addimage);
    on<AddUserBio>(_addbio);
    on<CreateUserprofile>(_adduserprofile);
    on<CreateUserAccount>(_signupuser);
    on<ResetSignupStates>(_resetstates);
    on<OnCheckBoxButton>(_checkbox);
  }

  _addemail(Changeemail event,Emitter<SignupStates>emit){
    emit(state.copyWith(email: event.email));
  }

  _addpassword(ChangePassword event,Emitter<SignupStates>emit){
    emit(state.copyWith(password: event.password));
  }

  _addimage(AddUserImage event,Emitter<SignupStates>emit){
    emit(state.copyWith(image: event.userimage));
  }

  _addusername(ChangeUserName event,Emitter<SignupStates>emit){
    emit(state.copyWith(username: event.username));
  }

  _addbio(AddUserBio event,Emitter<SignupStates>emit){
    emit(state.copyWith(userbio: event.userbio));
  }

  _checkbox(OnCheckBoxButton event,Emitter<SignupStates>emit){
    emit(state.copyWith(checkbox: !state.checkbox));
  }

  _signupuser(CreateUserAccount event,Emitter<SignupStates>emit)async{
    emit(state.copyWith(authStates: AuthStates.loading));

    try {

      await firebaseAuthentications.signupuser(state.email, state.password);
      var prefs =await SharedPreferences.getInstance();
      prefs.setString("email", state.email);
      prefs.setString("password", state.password);
      emit(state.copyWith(authStates: AuthStates.profile,message: "Signup Successfully Create Profile"));

    }on FirebaseAuthException catch(e){
      if(e.code == "email-already-in-use"){
        emit(state.copyWith(authStates: AuthStates.exists,message: e.code.toString()));
      }else{
        emit(state.copyWith(authStates: AuthStates.failure,message: e.code.toString()));
      }
    }
  }
  _adduserprofile(CreateUserprofile event,Emitter<SignupStates>emit)async{

    emit(state.copyWith(authStates: AuthStates.loading));

    try {
     await Future.delayed(Duration(seconds: 3));
      var prefs =await SharedPreferences.getInstance();
      prefs.setString("username", state.username);
      prefs.setString("userbio", state.userbio);
      prefs.setString("image", state.image);
      emit(state.copyWith(authStates: AuthStates.succes,message: "user profile created"));

    }catch(e){
      emit(state.copyWith(authStates: AuthStates.failure,message: e.toString()));
    }
  }

  _resetstates(ResetSignupStates event,Emitter<SignupStates>emit){
    emit(state.copyWith(authStates: AuthStates.initial,email: "",password:"",message: "",userbio: "",image: "",username: ""));
  }


}