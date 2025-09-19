


part of 'loginbloc.dart';


class LoginUserStates extends Equatable{

  final String email;
  final String password;
  final String message;
  final LoginStates loginStates;

 const LoginUserStates({
    this.loginStates = LoginStates.initial,
    this.password = "",
    this.email = "",
    this.message = ""
});

 LoginUserStates copyWith({
    String?email,
    String?password,
    String?message,
    LoginStates?loginStates
}){
   return LoginUserStates(
     email: email??this.email,
     password: password??this.password,
     message: message??this.message,
     loginStates: loginStates??this.loginStates
   );
}

  @override
  List<Object>get props => [email,password,message,loginStates];
}

