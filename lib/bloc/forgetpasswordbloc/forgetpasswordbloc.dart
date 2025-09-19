


import 'package:allaboutfirebase/allpaths.dart';
import 'package:allaboutfirebase/utils/enums.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

part 'forgetpasswordevent.dart';
part 'forgetpasswordstates.dart';


class ForgetPasswordBloc extends Bloc<ForgetPasswordEvent,ForgetPasswordStates>{
  final FirebaseAuthentications firebaseAuthentications;
  ForgetPasswordBloc(this.firebaseAuthentications):super(ForgetPasswordStates()){
    on<AddForgetEmail>(_sendemailresetpassword);
    on<SendForgetPasswrod>(_resetpassword);
    on<ResetForgetPaswordStates>(_resetstates);
  }

  _sendemailresetpassword(AddForgetEmail event,Emitter<ForgetPasswordStates>emit){
    emit(state.copyWith(email: event.email));
  }

  _resetpassword(SendForgetPasswrod event,Emitter<ForgetPasswordStates>emit)async{
    emit(state.copyWith(forgetPasswordEnum: ForgetPasswordEnum.loading));

    try {

      await firebaseAuthentications.forgetpassword(state.email);
      emit(state.copyWith(forgetPasswordEnum: ForgetPasswordEnum.success,message: "Send email reset password"));

    }on FirebaseAuthException catch(e){
      emit(state.copyWith(forgetPasswordEnum: ForgetPasswordEnum.failure,message: e.toString()));
    }
  }

  _resetstates(ResetForgetPaswordStates event,Emitter<ForgetPasswordStates>emit){
    emit(state.copyWith(email: "",forgetPasswordEnum: ForgetPasswordEnum.initial));
  }

}