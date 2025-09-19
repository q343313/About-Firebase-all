

part of 'forgetpasswordbloc.dart';


class ForgetPasswordStates extends Equatable{
  final  String email;
  final String message;
  final ForgetPasswordEnum forgetPasswordEnum;

  ForgetPasswordStates({
    this.forgetPasswordEnum = ForgetPasswordEnum.initial,
    this.email = "",
    this.message = ""
});

  ForgetPasswordStates copyWith({
    String?message,
    String?email,
    ForgetPasswordEnum?forgetPasswordEnum
}){
    return ForgetPasswordStates(
      forgetPasswordEnum: forgetPasswordEnum??this.forgetPasswordEnum,
      message: message??this.message,
      email: email??this.message
    );
  }

  @override
  List<Object>get props => [forgetPasswordEnum,message,email];
}