


part of 'signupbloc.dart';




abstract class SignupEvent extends Equatable{
  @override
  List<Object>get props => [];
}

class Changeemail extends SignupEvent{
  final String email;
  Changeemail({required this.email});
  @override
  List<Object>get props => [email];
}

class ChangePassword extends SignupEvent{
  final String password;
  ChangePassword({required this.password});
  @override
  List<Object>get props => [password];
}

class ChangeUserName extends SignupEvent{
  final String username;
  ChangeUserName({required this.username});
  @override
  List<Object>get props => [username];
}

class AddUserBio extends SignupEvent{
  final String userbio;
  AddUserBio({required this.userbio});
  @override
  List<Object>get props => [userbio];
}

class AddUserImage extends SignupEvent{
  final String userimage;
  AddUserImage({required this.userimage});
  @override
  List<Object>get props => [userimage];
}


class CreateUserAccount extends SignupEvent{}
class CreateUserprofile extends SignupEvent{}
class ResetSignupStates extends SignupEvent{}
class OnCheckBoxButton extends SignupEvent{}