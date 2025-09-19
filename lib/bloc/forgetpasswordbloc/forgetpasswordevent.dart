

part of 'forgetpasswordbloc.dart';


abstract class ForgetPasswordEvent extends Equatable{
  @override
  List<Object>get props => [];
}

class AddForgetEmail extends ForgetPasswordEvent{
  final String email;
  AddForgetEmail({required this.email});
  @override
  List<Object>get props => [];
}

class SendForgetPasswrod extends ForgetPasswordEvent{}

class ResetForgetPaswordStates extends ForgetPasswordEvent{}