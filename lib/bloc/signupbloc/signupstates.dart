

part of 'signupbloc.dart';

class SignupStates extends Equatable{

  final String email;
  final String username;
  final String userbio;
  final String message;
  final String password;
  final String image;
  final AuthStates authStates;
  final bool checkbox;

  const SignupStates({
    this.authStates = AuthStates.initial,
    this.userbio = "",
    this.username = "",
    this.password = "",
    this.email = "",
    this.image ="",
    this.message ="",
    this.checkbox = false
});

  SignupStates copyWith({
     String?email,
     String?username,
     String?userbio,
     String?message,
     String?password,
     String?image,
     AuthStates?authStates,
    bool?checkbox
}){
    return SignupStates(
      email: email??this.email,
      username: username??this.username,
      userbio: userbio??this.userbio,
      message: message??this.message,
      password: password??this.password,
      image: image??this.image,
      checkbox: checkbox??this.checkbox,
      authStates: authStates??this.authStates
    );
}

  @override
  List<Object>get props => [message,email,password,userbio,username,image,authStates,checkbox];
}